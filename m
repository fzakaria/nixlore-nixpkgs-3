From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 15:47:35 +0000
Message-ID: <64313.c508935649@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508935649
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think an escape hatch to opt-in to that old behavior would be okay if it
were left off by default.

On Sat, 6 Jul 2019, 17:36 dnaq, <notifications@github.com> wrote:

> Seems like cargo emits the following warning when trying to build the old
> version of c_vec.
>
> warning: path `/home/dna/t/c_vec-rs/src/c_vec.rs` was erroneously implicitly accepted for library `c_vec`,
> please rename the file to `src/lib.rs` or set lib.path in Cargo.toml
>
> So the patch should work, but someone needs to update the dependencies of
> way-cooler to avoid it breaking.,
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/64313?email_source=notifications&email_token=AAE365HP3N3OJV2GXATTH6DP6C3ZDA5CNFSM4H56WMJKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODZK3WOA#issuecomment-508934968>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365HNM475H2EXKYW4U3DP6C3ZDANCNFSM4H56WMJA>
> .
>
