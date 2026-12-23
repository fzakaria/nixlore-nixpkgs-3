From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nvidia-gpu-exporter: 1.15.1 -> 2.0.0
Date: Wed, 23 Dec 2026 10:06:10 +0000
Message-ID: <579500.c7988357261@nixpkgs.nixlore.dev>
In-Reply-To: <579500@nixpkgs.nixlore.dev>
References: <579500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579500#issuecomment-7988357261
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module always passes --collect.backend explicitly, so this update doesn't change behaviour for module users. I agree that nvml is the better default, but it renames the status metric and ignores a custom nvidia-smi-command, so I'd do that in a separate PR with a release note.
