From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailnag: use setup.py
Date: Thu, 19 Oct 2017 13:17:19 +0000
Message-ID: <30501.rc145695927@nixpkgs.nixlore.dev>
In-Reply-To: <30501.rc145393924@nixpkgs.nixlore.dev>
References: <30501@nixpkgs.nixlore.dev> <30501.rc145393924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30501#discussion_r145695927
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailnag/default.nix b/pkgs/applications/networking/mailreaders/mailnag/default.nix
> @@ -31,6 +33,10 @@ pythonPackages.buildPythonApplication rec {
>      pygobject3 dbus-python pyxdg
>    ];
>  
> +  buildPhase = "";
> +
> +  installPhase = "python2 setup.py install --prefix=$out";

@FRidh 
In `mailnag-config` plugins are not seen, then when closing `mailnag-config` it should start `mailnag`, but it can't with error `No such file or directory: 'IOError: [Errno 2] No such file or directory: '/usr/share/applications/mailnag.desktop'`. 
Then starting `mailnag` manually and trying to send email myself - there should be libnotify notification but there is none. 
These things are not happening when these `buildPhase and installPhase` are here. 
This is the patching `setup.py` does https://github.com/pulb/mailnag/blob/master/setup.py#L22
