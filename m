From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Wed, 12 Jul 2017 11:25:53 +0000
Message-ID: <26974.rc126928788@nixpkgs.nixlore.dev>
In-Reply-To: <26974.patch.aad0ebb19454@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev> <26974.patch.aad0ebb19454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#discussion_r126928788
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

What's this custom string type (above) + append for? Why can't this use `std::string`?
