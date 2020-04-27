From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycoin: init at 0.90.20200322
Date: Mon, 27 Apr 2020 15:10:57 +0000
Message-ID: <85994.rc415897464@nixpkgs.nixlore.dev>
In-Reply-To: <85994.rc415886374@nixpkgs.nixlore.dev>
References: <85994@nixpkgs.nixlore.dev> <85994.rc415886374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85994#discussion_r415897464
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # Disable tests depending on online services
> +  checkPhase = ''
> +    pytest --deselect=tests/services/services_test.py::ServicesTest \
> +           --deselect=tests/cmds/cmdline_test.py::CmdlineTest::test_tx_pay_to_opcode_list_txt \
> +           --deselect=tests/cmds/tx_test.py::TxTest::test_tx_fetch_unspent \
> +           --deselect=tests/cmds/tx_test.py::TxTest::test_tx_with_gpg
> +  '';

Oh yeah, forgot to add this. Contents of pytestCheckHook FYI
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
