From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Wed, 28 Aug 2019 08:37:31 +0000
Message-ID: <65470.c525643225@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-525643225
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it looks like the dashboard is now enabled by default

Ah.. You mean, in the test? (https://github.com/NixOS/nixpkgs/pull/65470/files#diff-07c1a40dbc7cbf287840ba0dbbf4cd10R44)
I suspect that what happens silently in the mgr-daemons is similar to what happens when you try enabling it manually:

```
$ ceph mgr module enable dashboard
Error ENOENT: module 'dashboard' reports that it cannot run on the active manager daemon: No module named 'jwt' (pass --force to force enablement)
```
and then the dashboard just stays disabled, with the cluster still being healthy.

What I don't know though; is why the dashboard code is even still in tree and still exist in the mgr-module namespace? I've read the same release note as @lejonet, hence I would have expected something like: `Error ENOENT: all mgr daemons do not support module 'dashboard'`.

Anyway. We can of course remove the attempted dashboard enabling from the test, and we should be able to remove the cherrypy patches on `dashboard/module.py` as well, since we don't use/support the dashboard.

Also; The NixOS test fails for other reasons. Pretty embarrassing. I'll have a look at that as well. :)
