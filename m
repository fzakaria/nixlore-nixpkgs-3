From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Wed, 16 Jul 2014 21:36:03 +0000
Message-ID: <3101.c49230766@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-49230766
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the LaunchAgent and LaunchDaemon distributed with XQuartz:

`/Library/LaunchAgents/org.macosforge.xquartz.startx.plist`:
``` xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple Computer//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
  <dict>
    <key>Label</key>
    <string>org.macosforge.xquartz.startx</string>
    <key>ProgramArguments</key>
    <array>
      <string>/opt/X11/lib/X11/xinit/launchd_startx</string>
      <string>/opt/X11/bin/startx</string>
      <string>--</string>
      <string>/opt/X11/bin/Xquartz</string>
    </array>
    <key>Sockets</key>
    <dict>
      <key>org.macosforge.xquartz:0</key>
      <dict>
        <key>SecureSocketWithKey</key>
        <string>DISPLAY</string>
      </dict>
    </dict>
    <key>ServiceIPC</key>
    <true/>
    <key>EnableTransactions</key>
    <true/>
  </dict>
</plist>
```
`/Library/LaunchDaemons/org.macosforge.xquartz.privileged_startx.plist`:
``` xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
  <dict>
    <key>Label</key>
    <string>org.macosforge.xquartz.privileged_startx</string>
    <key>ProgramArguments</key>
    <array>
      <string>/opt/X11/lib/X11/xinit/privileged_startx</string>
      <string>-d</string>
      <string>/opt/X11/lib/X11/xinit/privileged_startx.d</string>
    </array>
    <key>MachServices</key>
    <dict>
      <key>org.macosforge.xquartz.privileged_startx</key>
      <true/>
    </dict>
    <key>TimeOut</key>
    <integer>120</integer>
    <key>EnableTransactions</key>
    <true/>
  </dict>
</plist>
```
