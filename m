From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 15:34:16 +0000
Message-ID: <35893.rc172881410@nixpkgs.nixlore.dev>
In-Reply-To: <35893.rc172879868@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev> <35893.rc172879868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#discussion_r172881410
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -161,22 +162,25 @@ static int make_caps_ambient(const char *selfPath)
> [...]
> -    char selfPath[PATH_MAX];
> -    int selfPathSize = readlink("/proc/self/exe", selfPath, sizeof(selfPath));
> +    int selfExe = open("/proc/self/exe", O_PATH | O_CLOEXEC | O_NOFOLLOW);
> +    assert(selfExe != -1);
> +    struct stat st;
> +    assert(fstat(selfExe, &st) != -1);
> +    size_t selfPathCap = st.st_size + 1;
> +    // Purposefully leak this, it's not going to be around for long...

@ixmatus Our last use of `selfPath` is just before `execve`. If that succeeds, the memory will be freed. If it fails, it will be freed when we exit a few lines later. The only reason to explicitly call `free` would be to satisfy humans checking for good coding practices, and the explicit comment is easier to find than scanning for the matching `free` IMO. But happy to throw in a `free` if that would be better.
