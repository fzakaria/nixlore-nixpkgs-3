From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 19:07:04 +0000
Message-ID: <581672.c8263070343@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#issuecomment-8263070343
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231190704.nplv1wuh2P9X7oE7C158D-AOYanjfZoqP_Tztzdn5Og@z>

I agree with @tebriel that environment variable names shouldn't need validation any more. It made more sense to me when the code was doing translations, so it was less obvious what was valid vs. broken.

I would lean against declaring `UN_WEBSERVER_LISTEN_ADDR` in the module though, since it can be configured in the webui, so always declaring it would remove that functionality for users. I only set `UN_CONFIG_FILE`/`UN_LOG_FILE`/`UN_WEBSERVER_LOG_FILE` because the `dataDir` and `logDir` options exist to coordinate them with the systemd service currently.
