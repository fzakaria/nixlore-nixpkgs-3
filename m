From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql 11.1 -> 11.2 changes storage dir, breaks applications
Date: Thu, 21 Feb 2019 10:33:04 +0000
Message-ID: <56134.c465948210@nixpkgs.nixlore.dev>
In-Reply-To: <56134@nixpkgs.nixlore.dev>
References: <56134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56134#issuecomment-465948210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can now tell what causes this behaviour: When upgrading, the new service is configured to use a different storage directory: /var/lib/postgresql/11.2/ instead of /var/lib/postgresql/11.1/. This means when upgrading to 11.2, the data is not transferred.
Both applications failed, because their databases were missing.
