From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Mon, 20 Apr 2020 17:04:03 +0000
Message-ID: <85515.c616686727@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-616686727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not it. The reason is the wrappers are not adding typelibs from
the package itself to `GI_TYPELIB_PATH`.

On Mon, 20 Apr, 2020 at 07:29, SuperBo <notifications@github.com> wrote:
> I think the main reason is file
> *ibus-1.5.22/lib/python3.7/site-packages/gi/overrides/IBus.py can't
> be found by pyGObject
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
