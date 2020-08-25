From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Tue, 25 Aug 2020 09:32:01 +0000
Message-ID: <76794.c679916234@nixpkgs.nixlore.dev>
In-Reply-To: <76794@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#issuecomment-679916234
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you are saying, but I think this warrants a warning box. This is
a very confusing bug from a user perspective and having a self-contained
warning box describing the problem can save time for the reader. If we want
to remove the warning box, the section needs to be tweaked because the
warning box contains the example that is used in the following paragraph.

On a related note, any idea on what can be done to push this PR past the
finish line? This bug has been known for a long time, there was a TODO in
the doc, I offered some content almost 8 months ago and I cannot seem to
get traction to get this merged in.

On Sat, Aug 22, 2020 at 10:50 AM Silvan Mosberger <notifications@github.com>
wrote:

> *@Infinisil* commented on this pull request.
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r475098189>:
>
> >      <para>
> -     TODO: more about tweaking the attribute, etc.
> +     <command>nix-env</command> silenty disregards the outputs selected by the user, and instead installs the outputs from <varname>meta.outputsToInstall</varname>. For example,
>
> This is already mentioned in the paragraph above. Can probably remove the
> warning section.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/76794#pullrequestreview-472931374>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAC5LGTA4DMMHGK5OHZUDTLSB7LKTANCNFSM4KB4LVKQ>
> .
>
