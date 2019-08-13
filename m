From: "brkorb" <brkorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Tue, 13 Aug 2019 14:00:45 +0000
Message-ID: <66552.c520847142@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#issuecomment-520847142
X-GitHub-Login: brkorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch will not work. It assumes tar is GNU tar. This patch requires a
configure time test to ensure that that is true. I'd recommend a shell
function that wraps the "tar" invocation. The contents of that function
would have to depend on finding a GNU tar.

On Tue, Aug 13, 2019 at 12:50 AM Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/tools/misc/autogen/libopts-r13y.patch
> <https://github.com/NixOS/nixpkgs/pull/66552#discussion_r313260600>:
>
> > @@ -0,0 +1,13 @@
> +--- a/pkg/libopts/mklibsrc.sh     2019-08-13 06:43:38.670875866 +0200
> ++++ b/pkg/libopts/mklibsrc.sh     2019-08-13 06:42:08.046283976 +0200
> +@@ -113,7 +113,8 @@
> + cd ..
> + echo ! cd `pwd`
> + echo ! tar cvf ${tag}.${sfx} ${tag}
> +-tar cvf - ${tag} | $gz > ${top_builddir}/autoopts/${tag}.${sfx}
> ++tar --sort=name --mtime=0 cvf - ${tag} \
> ++  | $gz > ${top_builddir}/autoopts/${tag}.${sfx}
>
> cc @andir <https://github.com/andir>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/66552?email_source=notifications&email_token=AAJPOOBBBHDVJE4VA3P6HUDQEJRTZA5CNFSM4ILHC4KKYY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCBLJ4OY#pullrequestreview-274112059>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAJPOOG6CCJZGP3JHPEJKKDQEJRTZANCNFSM4ILHC4KA>
> .
>

--
 - Bruce
