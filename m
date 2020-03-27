From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Fri, 27 Mar 2020 18:19:28 +0000
Message-ID: <83447.c605194403@nixpkgs.nixlore.dev>
In-Reply-To: <83447@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#issuecomment-605194403
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer @FRidh at this point it's just #83306 & #80662 left to finish #78772. I could wrap up the rest of the qiskit fixes in one PR, there's no new packages at this point. That way I could also demonstrate via bot that they all build. 

Summary of remaining qiskit fixes (all done, just didn't want to keep spamming PRs):
* Add ``pythonPackages.qiskit-[aer, ignis, aqua]``. See #83306, #80662 
* Delete ``pythonPackages.IBMQuantumExperience`` (superseded by ``pythonPackages.qiskit-ibmq-provider`` in merged #83320 )
* bump ``pythonPackages.qiskit`` -> 0.16.2, remove broken tag, make it a superset of the ``qiskit-[terra,aer,ignis,aqua]`` packages. #78772
