From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Sat, 09 Jun 2018 08:12:52 +0000
Message-ID: <41616.c395950234@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395950234
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experiments I don't think there's a problem with the test itself. https://hydra.nixos.org/build/75538093 fails because the gnome3 session reproducibly fails to start in a VM with the slim display manager (which is the default used in the test), while it works fine with lightdm and gdm. Don't know why yet, the logs don't tell much.
@jtojnar maybe you have an idea ?

I did my experiments on the same revision as the hydra test failure. Cannot test this on current master as some gnome3 packages currently fail to build, so these will have to be fixed first.
