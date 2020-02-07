From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Fri, 07 Feb 2020 12:20:14 +0000
Message-ID: <30864.c583367280@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-583367280
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mlocate’s `updatedb` doesn’t have a `--localuser` option like findutils’ `updatedb` does. Therefore, the NixOS module _ignores_ `services.locate.localuser` when using mlocate (#26191). It prints a warning to indicate that your expectation has been violated.

I see, in this context, the above makes sense.



> Given that mlocate is designed with an `updatedb` that indexes everything and a `locate` that only shows you your own files, there doesn’t seem to be much point in running mlocate’s `updatedb` as another user. If you want that, why not switch back to findutils?

I actually want the full system indexing. To me `locate` has always been a synonym of `find / ...`, except several times faster.

Thanks for the clarification!
