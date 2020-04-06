From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Mon, 06 Apr 2020 16:09:36 +0000
Message-ID: <83447.c609888623@nixpkgs.nixlore.dev>
In-Reply-To: <83447@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#issuecomment-609888623
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python37Packages.qiskit-aqua python38Packages.qiskit-aqua
Left ``python3Packages.pyscf`` discussions "unresolved" above, even though they're actually resolved, as future notes for anyone who finds this issue linked in description.

Traced failing build to ``pythonPackages.qiskit-aer`` which had original unfree dependency and so couldn't test against ``aarch64`` on ofborg. Left notes about what the issue is; fully resolving it would require packaging https://github.com/beltoforion/muparserx, which I'll leave for another day.
