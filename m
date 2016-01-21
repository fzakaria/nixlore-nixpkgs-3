From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Thu, 21 Jan 2016 18:10:18 +0000
Message-ID: <12516.c173658801@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-173658801
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note, `lightdm-gtk-greeter` has a hard dependency on X.Org, and only supports cairo compiled with GLX.  Cairo can be compiled with GLX, a X.Org specific OpenGL implementation, or GL ES which is a display server agnostic implementation (can't be compiled with both).  If you want to support wayland or any display server other than X.Org, lighdm is not the best choice at the moment.

Maybe one of the alternative lightdm  greeters doesn't have a dependency on X.Org, but I haven't checked.  I am also not sure on lightdm itself; I believe it also has a hard dependency on X.Org.
