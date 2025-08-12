From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Tue, 12 Aug 2025 06:13:57 +0000
Message-ID: <23676.c3177851400@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-3177851400
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh so what is the current recommended approach for programs that need nested python calls? (E.g. robotframework-python recursively calls python to run tests in parallel) My understanding is that to get a clean solution we would need to add an extra environment variable to say after how deep `NIX_PYTHONPATH` should be propagated (e.g. decreasing by 1 at each recursive call, with a spetial value -1 to say that we never clear `NIX_PYTHONPATH`), but since we don't have it for now I'm not sure what would be a clean solution here in the meantime. I tried some approaches in https://discourse.nixos.org/t/use-nix-pythonpath-in-recursive-calls/67863 but since the wrapper uses single quotes it fails. I've seen https://discourse.nixos.org/t/python-program-cant-invoke-module-in-same-package/54969/2 that patches each Popen call but that is too hard to maintain and it is error prone.
