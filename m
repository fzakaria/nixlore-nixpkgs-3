From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:45:39 +0000
Message-ID: <31223.c341866504@nixpkgs.nixlore.dev>
In-Reply-To: <31223@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#issuecomment-341866504
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's the idea.  Postgres doesn't need to be enabled, but you do need to switch `database_type`.  Perhaps postgres is a better default, but then we're getting into seriously breaking changes.  Maybe base it on `system.stateVersion`?
