From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 05 Jun 2018 15:47:30 +0000
Message-ID: <41165.rc193124655@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r193124655
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu-test/encode-video.c b/pkgs/applications/virtualization/qemu-test/encode-video.c
> @@ -0,0 +1,737 @@
> [...]
> +            maybe_close_avio(fcontext);
> +        avformat_free_context(fcontext);
> +    }
> +    gzclose_r(ifile);
> +    av_dict_free(&opt);
> +
> +    return ecode;
> +}

IMHO the Nixpkgs repo is really not the place to store large C source files.
