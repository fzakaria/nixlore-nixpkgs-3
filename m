From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Thu, 02 Jan 2020 23:28:54 +0000
Message-ID: <76824.rc362667797@nixpkgs.nixlore.dev>
In-Reply-To: <76824.rc362629765@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev> <76824.rc362629765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#discussion_r362667797
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.3.1-r${rev}";
> +  src = fetchsvn {
> +    url = "https://svn.code.sf.net/p/ourorgan/svn/trunk";
> +    inherit rev;
> +    sha256 = "0xzjdc2g4gja2lpmn21xhdskv43qpbpzkbb05jfqv6ma2zwffzz1";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config gcc ];

Thanks for the feedback, I removed `gcc`.

Concerning the warning: I don't see that warning on my NixOS machine, but on ArchLinux (on different hardware), it appears too. I doesn't seem to have any consequences, the program works just fine. I think I'll just use the package, and try to fix problems as they come along :-)
