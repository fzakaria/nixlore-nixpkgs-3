From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 13:09:29 +0000
Message-ID: <39336.rc183387754@nixpkgs.nixlore.dev>
In-Reply-To: <39336.patch.e109784f84d4@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev> <39336.patch.e109784f84d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183387754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.version b/.version
> @@ -1 +1 @@
> -18.09
> +18.09

Looking at the [history of this .version file](https://github.com/NixOS/nixpkgs/commits/master/.version), there were a couple times where this has been updated to remove the trailing newline, and the reason for that is the `nixpkgs/.editorconfig` file which specifies that a trailing newline should be inserted for all files. You can add the following section to that file to prevent further newline insertions for that file:

```ini
[.version]
insert_final_newline = false
```
