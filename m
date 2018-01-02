From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: support testing user units
Date: Tue, 02 Jan 2018 16:27:58 +0000
Message-ID: <32845.rc159260758@nixpkgs.nixlore.dev>
In-Reply-To: <32845.patch.e538e00404a7@nixpkgs.nixlore.dev>
References: <32845@nixpkgs.nixlore.dev> <32845.patch.e538e00404a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32845#discussion_r159260758
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
> @@ -373,6 +373,18 @@ sub getUnitInfo {
> [...]
> +sub systemctl {
> +    my ($self, $q, $user) = @_;
> +    my $cmd = "systemctl";
> +    if ($user) {
> +        $cmd = "XDG_RUNTIME_DIR=/run/user/`id -u` systemctl --user";
> +    }
> +
> +    my ($status, $lines) = $self->execute("su -l $user -c '$cmd $q'");

Can we run into shell quoting issues, since a second shell is spawned?
