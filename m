From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix mattermost systemd unit
Date: Fri, 17 Feb 2017 12:47:13 +0000
Message-ID: <22899.r22487797@nixpkgs.nixlore.dev>
In-Reply-To: <22899@nixpkgs.nixlore.dev>
References: <22899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22899#pullrequestreview-22487797
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think a better solution would be to keep `PrivateTmp` enabled and either use `-h localhost` if `cfg.localDatabaseCreate` is enabled in the `preStart` hook. Or maybe try `JoinsNamespaceOf` with the postgresql service.
