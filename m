From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Sun, 22 Oct 2017 17:47:19 +0000
Message-ID: <30682.c338495716@nixpkgs.nixlore.dev>
In-Reply-To: <30682@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682#issuecomment-338495716
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

- Yes, you are right, `zlib` is currently enabled. I assumed that `callPackage` does not fill the value with a default, such as `zlib = null`, but I'm apparently wrong.
- Alembic works without `szip`, you are right, and I understand the issue about the `szip` license, so I won't complain and override locally my project to get `szip`.

So the issue about `szip` and `zlib` can be closed. What about hdf5 and threading?
