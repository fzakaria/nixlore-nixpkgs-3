From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Sat, 25 May 2019 13:01:05 +0000
Message-ID: <61742.c495916723@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-495916723
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sadly that's the case. We can of course add an argument like `extraLibraries` to allow users adding libraries on their own. But also adding them by ourselves is a good idea at least for common libraries like those you listed. We would cover most cases after some time because games tend to depend on stuff from Steam Runtime and not much more, at least no random obscure libraries.

On May 25, 2019 3:54:28 PM GMT+03:00, Silvan Mosberger <notifications@github.com> wrote:
>Thanks, that at least worked for that specific error, then I needed to
>add a whole bunch more stuff:
>
>- nspr
>- gnome2.GConf
>- libXdamage
>- libXfixes
>- libXtst
>- libXScrnSaver
>
>This made the launcher succeed, but to actually launch the game I also
>needed to add `jdk` for Java.
>
>I'm wondering, will every game require having to tweak the
>dependencies? Because that seems far from optimal. On other distro's
>you can just install the libraries needed and be done, and lutris
>probably expects that, but with NixOS's `buildFHSUserEnv` I don't think
>that's possible.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-495916319

--
Nikolay.
