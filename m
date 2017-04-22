From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Expose interactive shell scripts
Date: Sat, 22 Apr 2017 00:11:49 +0000
Message-ID: <25080.c296332080@nixpkgs.nixlore.dev>
In-Reply-To: <25080@nixpkgs.nixlore.dev>
References: <25080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25080#issuecomment-296332080
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `$out` seems to contain stuff like static libraries (`share/go/pkg/linux_amd64/github.com/junegunn/fzf/src/algo.a`) which isn't needed at runtime. Now if those files aren't needed at all (i.e. the package doesn't provide a go library that other packages can link against) then those should be deleted and only then the extra output can be dropped.
