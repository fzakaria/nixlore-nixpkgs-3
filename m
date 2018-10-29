From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Mon, 29 Oct 2018 18:18:19 +0000
Message-ID: <24563.c434022760@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-434022760
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silverhook The file `$HOME/.config/ksmserverrc` can contain path to the `/nix/store/`. For example:
```
restartCommand1=/nix/store/wvym95h2mhg6gl8vppnnrh9vrb31yp41-powerdevil-5.13.4/lib/libexec/org_kde_powerdevil,-session,1078323730000153736744200000010510008_1539681578_14591
```
 When you upgrade powerdevil, that file is not automatically updated. You can fix the problem by removing those lines from that file.
You might have to be logged out of Plasma when you do so because that file is written when you log out.
