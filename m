From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Tue, 06 Sep 2016 03:53:24 +0000
Message-ID: <18222.c244843945@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244843945
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of huha for nothing it seems. dbus is perfectly happy being socket activated. As long as `dbus.socket` is there, the service will spawn as needed. So https://github.com/peterhoeg/nixpkgs/commit/44649916d37aa5b10c68683362a1e2a292cc9c38#diff-0f9abc0ccc592c8557ba7f1034ad33ceR131 can be removed.
