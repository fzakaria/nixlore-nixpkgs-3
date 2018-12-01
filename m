From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio/minio-client: update
Date: Sat, 01 Dec 2018 09:20:05 +0000
Message-ID: <51300.c443412573@nixpkgs.nixlore.dev>
In-Reply-To: <51300@nixpkgs.nixlore.dev>
References: <51300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51300#issuecomment-443412573
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This comment previously said not to merge)

There is a bug with minio and `MINIO_BROWSER=off`, in which an infinite redirect to `http(s)://host/minio/minio/minio/minio/...` happens. minio/minio#6907

We could wait until it is resolved, try to patch it, or just merge anyway.
