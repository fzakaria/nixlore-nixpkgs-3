From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 07:25:59 +0000
Message-ID: <41242.rc192009586@nixpkgs.nixlore.dev>
In-Reply-To: <41242.rc191902429@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev> <41242.rc191902429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#discussion_r192009586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  
> +  src = fetchgit {
> +    url = "https://github.com/PowerShell/PowerShell.git";
> +    rev = "v${version}";
> +    sha256 = "0hhh33cdfs29gy73p6bp56nqqv3cr3x9r3j7ib6141arp5yn0kxf";
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    deepClone = true;

Is it possible to patch the build system to not depend on .git? deepClone tends to break checksums quite often.
