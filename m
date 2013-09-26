From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Thu, 26 Sep 2013 15:46:29 +0000
Message-ID: <1012.c25178734@nixpkgs.nixlore.dev>
In-Reply-To: <1012@nixpkgs.nixlore.dev>
References: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25178734
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you ask me, and this is not primary vim related, i don't like the fact
about generating packages.

Nix expression could be parsed in a tree like representation and then also
edited like that(that's what augeas do).
Then instead of genearating packages, we would merge two trees or only do
automatic incremental updates when possible (integrate that with hyda and
you see the awesomeness).

I think this would be much better and general solution. I will try to do
something like this.

You can simply replace it with whatever way fits your workflow best. In the
end it only sets name and src.
Even if you drop it won't care that much. I will keep local branches.
I just worked on vim plugins to provide a starting point so that others can
do what they have to do - but get it right (eg create helptags).

The most simple solution would be create some viml code creating all those
vim derivations and get packages from VAM-kr.

The general clean solution would also mean rewrite vim.sf.net. There _is_ a
lot to fix. But not only on the website, in Vim itself. But without funding
I cannot work on it :(

—
Reply to this email directly or view it on
GitHubhttps://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25176798
.
