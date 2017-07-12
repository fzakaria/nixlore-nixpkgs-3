From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Wed, 12 Jul 2017 11:32:53 +0000
Message-ID: <26974.rc126929906@nixpkgs.nixlore.dev>
In-Reply-To: <26974.rc126928788@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev> <26974.rc126928788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#discussion_r126929906
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/expand-response-params.c b/pkgs/build-support/cc-wrapper/expand-response-params.c
> @@ -0,0 +1,84 @@
> [...]
> +        assert(s->data);
> +    }
> +}
> +
> +void append(String *s, const char *data, size_t len) {
> +    resize(s, s->len + len);
> +    memcpy(s->data + s->len - len, data, len);
> +}

Ah, I got confused that there's a proposed C++ implementation, but this one is not that, this is a C implementation. So nevermind.
