From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 05 May 2020 12:44:35 +0000
Message-ID: <86561.c624033162@nixpkgs.nixlore.dev>
In-Reply-To: <86561@nixpkgs.nixlore.dev>
References: <86561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86561#issuecomment-624033162
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh @misuzu Is there an option to define additional options? E.g. some things are missing:
> 
> * S3 cache
> * Pull policy
> * Session server
> * Sentry DSN

Yes, there is `registrationFlags`.
`Session server` and `Sentry DSN` should be easy to add to module, in the meantime you can add them manually to `/var/lib/gitlab-runner/.gitlab-runner/config.toml`.
