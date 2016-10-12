From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 12 Oct 2016 16:08:37 +0000
Message-ID: <4998.c253259122@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-253259122
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar You should just go in the opposite direction and use the nice `=` feature, try: 

```
build-sandbox-paths = /bin/sh=/nix/store/a6gkm5vdylpjnsp9wzcb0c7kz11a3pak-bash-4.3-p46/bin/sh /nix/store/54k2pd57hqs7bz6dam7aw05slry9zzhh-glibc-2.24 /nix/store/a6gkm5vdylpjnsp9wzcb0c7kz11a3pak-bash-4.3-p46
```

Obviously, the `bash` and `glibc` paths should be substituted; obviously, you should autogenerate that text on update.
