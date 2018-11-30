From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of proprietary software
Date: Fri, 30 Nov 2018 00:36:13 +0000
Message-ID: <22517.c443046930@nixpkgs.nixlore.dev>
In-Reply-To: <22517@nixpkgs.nixlore.dev>
References: <22517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22517#issuecomment-443046930
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frigatefreedom Could you please describe in more detail how you managed to install ANSYS?

I manage to start their InstallShield, but cannot proceed further - it complains that it cannot find JRE.

This is what I do:
`steam-run bash`
`ANS_IGNOREOS=true JAVA_HOME=/usr/lib/openjdk ./install -is:javahome /usr/libopenjdk/`

My relevant piece of configuration.nix: 
`environment.systemPackages = with pkgs; [
    (steam.override {
    nativeOnly = true;
    extraPkgs = pkgs: [ bc openjdk xpdf ];
    }).run ]`
