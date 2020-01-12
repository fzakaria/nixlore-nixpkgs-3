From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Sun, 12 Jan 2020 00:55:27 +0000
Message-ID: <73741.c573369162@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-573369162
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 
> So the answer is no, an upgrade from NixOS `19.03` to `20.03` will not "work" without sysadmin intervention. Users expect (or at least users **should** expect) that between major releases of NixOS they will need to read release notes and deal with any potential issues. The same is true for any distribution which makes releases.

At least to my understanding Gitea's use *breaking changes* might be a bit different from what has been asked here:
If you go through the list of *breaking changes*, it's mostly a change or deprecation of API or UI functions. So services depending on Giteas API might have to be adapted, and that's ok.
But what @foxit64 might be asking for (and if they aren't than I do ask) ist the question of a working upgrade path: My experience from using Gitea on a non-NixOS system so far was that it handles database schema migrations or filesystem structure changes automatically if you continuously upgrade to the next version. But that might not be the case if you skip major-ish versions like going from 1.9.x to 1.11.x (which already has an RC out) might not work automatically. For eg. Nextcloud you are supposed not to skip versions.

The release notes don't say anything so we can either assume that implying everything's fine, or taking that as something to check before the next release.
