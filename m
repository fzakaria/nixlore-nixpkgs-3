From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Tue, 10 Mar 2020 16:50:20 +0000
Message-ID: <72125.c597193384@nixpkgs.nixlore.dev>
In-Reply-To: <72125@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#issuecomment-597193384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just a little concerned about the following scenario:
```
meta = with lib; {
  ...
  maintainers = with maintainers; with teams; [ jonringer grahamc ] ++ freedesktop.members;
  ...
```

hard to know where the attr's are coming from, I guess it could be changed to:
```
meta = with lib; {
  ...
  maintainers = with maintainers; [ jonringer grahamc ] ++ teams.freedesktop.members;
  ...
```
similar to the PR, and that's fairly acceptable.

Knowing what attr's are being introduce by a `with` clause has been a consistent user-pain for nix, even outside of this PR. So I won't hold it against it.
