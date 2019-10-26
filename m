From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: disable telemetry
Date: Sat, 26 Oct 2019 13:44:02 +0000
Message-ID: <63697.c546603820@nixpkgs.nixlore.dev>
In-Reply-To: <63697@nixpkgs.nixlore.dev>
References: <63697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63697#issuecomment-546603820
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recommended way by upstream to disable telemetry is to create an new main module: https://github.com/caddyserver/caddy#build. Since we also need this to package caddy modules in the future, I've rewritten this PR to overwrite the default main module with a custom one to disable the telemetry. Also rebased onto the current master.

You can check if telemetry is disabled by checking if `caddy -disabled-metrics foo` is failing with an error.
