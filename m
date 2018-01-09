From: "Brian Olsen" <brian@maven-group.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system: socket unit restart logic
Date: Tue, 09 Jan 2018 17:28:38 +0000
Message-ID: <33661.patch.3d7d722fe270@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661/commits/3d7d722fe2706251c200376cbf549ba5aa78754b
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When only a socket systemd unit is changed nothting is done to restart
the service. This adds logic to stop the service and dependent sockets
and start the sockets again.
---
 .../activation/switch-to-configuration.pl     | 43 ++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 87a4ab2a586d..28a328f10e45 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -212,8 +212,49 @@ while (my ($unit, $state) = each %{$activePrev}) {
                 # Reload the changed mount unit to force a remount.
                 $unitsToReload{$unit} = 1;
                 recordUnit($reloadListFile, $unit);
-            } elsif ($unit =~ /\.socket$/ || $unit =~ /\.path$/ || $unit =~ /\.slice$/) {
+            } elsif ($unit =~ /\.path$/ || $unit =~ /\.slice$/) {
                 # FIXME: do something?
+            } elsif ($unit =~ /\.socket$/) {
+                my $unitInfo = parseUnit($newUnitFile);
+                my $service = $unitInfo->{Service} // "$baseName.service";
+                if (defined $activePrev->{$service}) {
+                    # Service is active so check if we should restart it
+                    my $serviceUnitFile = "$out/etc/systemd/system/$service";
+                    my $serviceInfo = parseUnit($serviceUnitFile);
+
+                    if (boolIsTrue($serviceInfo->{'X-ReloadIfChanged'} // "no") ||
+                        !boolIsTrue($serviceInfo->{'X-RestartIfChanged'} // "yes") ||
+                        boolIsTrue($serviceInfo->{'RefuseManualStop'} // "no") ||
+                        !boolIsTrue($serviceInfo->{'X-StopIfChanged'} // "yes"))
+                    {
+                        # Service is not stopped and then started on change so
+                        # respect that by not doing anything with the changed
+                        # socket
+                        $unitsToSkip{$unit} = 1;
+                    } else {
+                        # To restart a socket when the service is running we
+                        # need to stop the service and all its sockets and then
+                        # we can start all the sockets again.
+                        my @sockets = split / /, ($serviceInfo->{Sockets} // "");
+                        if (scalar @sockets == 0) {
+                            @sockets = ("$baseName.socket");
+                        }
+                        foreach my $socket (@sockets) {
+                            if (defined $activePrev->{$socket}) {
+                                $unitsToStop{$socket} = 1;
+                                $unitsToStart{$socket} = 1;
+                                recordUnit($startListFile, $socket);
+                            }
+                        }
+                        $unitsToStop{$service} = 1;
+                    }
+                } else {
+                    # When service is not active we can simply stop and start
+                    # the socket
+                    $unitsToStop{$unit} = 1;
+                    $unitsToStart{$unit} = 1;
+                    recordUnit($startListFile, $unit);
+                }
             } else {
                 my $unitInfo = parseUnit($newUnitFile);
                 if (boolIsTrue($unitInfo->{'X-ReloadIfChanged'} // "no")) {
