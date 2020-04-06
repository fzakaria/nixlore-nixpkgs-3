From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Mon, 06 Apr 2020 20:01:36 +0000
Message-ID: <78772.c610006979@nixpkgs.nixlore.dev>
In-Reply-To: <78772@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#issuecomment-610006979
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. After the merge of #83447, I updated this PR with the FINAL STEPS!!!
* updated the ``qiskit-ibmq-provider`` to v0.6.0 (required new jupyter extensions for tests to run properly, I'm fine removing them if people have strong opinions).
* Updated ``python3Packages.qiskit`` to 0.17.0
* Removed deprecated ``python3Packages.IBMQuantumExperience`` (superseded by ``python3Packages.qiskit-ibmq-provider``).

@GrahamcOfBorg build python37Packages.qiskit python38Packages.qiskit
@GrahamcOfBorg eval
(this will probably time out b/c the tests in ``python37Packages.qiskit-aqua`` take > 3600s on ofborg. I can disable a few more of them if preferred). Does anyone know if there are similar timeout issues on Hydra?
