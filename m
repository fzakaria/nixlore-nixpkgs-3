From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add hook to check against dependencies in a requirements.txt file
Date: Thu, 24 Oct 2019 20:06:21 +0000
Message-ID: <71908.c546080985@nixpkgs.nixlore.dev>
In-Reply-To: <71908@nixpkgs.nixlore.dev>
References: <71908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71908#issuecomment-546080985
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes those cases are bad because they freeze at patch level. Typically we
don't do anything with requirements.txt although sometimes setup.py loads
them.

There are however cases, such as web apps, where we so want to check that
we have all dependencies. Of course, if everything is pinned at patch level
that is bad, but those restrictions can be patched away still giving us a
useful test.

On Thu, Oct 24, 2019, 18:43 Jon <notifications@github.com> wrote:

> not sure how i feel about this, I've seen a lot of cases where people just
> do pip freeze > requirements.txt as a way to ensure everyone has exactly
> the same packages.
>
> As far as i understand, a requirements.txt is aimed more at being a system
> (many project) construct rather than a per-package construct
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71908?email_source=notifications&email_token=AAQHZ32ZA57VRUHIFSPS2W3QQHGEDA5CNFSM4JEUYQX2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOECFVYLY#issuecomment-546004015>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ33VNV6MBB2LRVMJYLTQQHGEDANCNFSM4JEUYQXQ>
> .
>
