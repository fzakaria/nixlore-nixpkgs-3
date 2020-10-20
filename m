From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 20 Oct 2020 12:49:01 +0000
Message-ID: <85810.r512629384@nixpkgs.nixlore.dev>
In-Reply-To: <85810@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#pullrequestreview-512629384
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Few more minor text comments
* [x] Commits LGTM
* [x] Builds via ``nix-review`` locally.

HOWEVER, ``manticore`` takes a really long time to test (~20 mins). Did you see the same? Would you be able to disable some unused tests or whatever is needed to shorten the test time? There's no reason for it to take longer than ~5-10 mins to test. As a rule of thumb, I tend to disable any tests that last longer than 5-10 seconds (checked by building with ``pytestFlagsArray = [ ... "--durations=20"];``
