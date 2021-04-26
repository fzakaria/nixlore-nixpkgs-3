From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Mon, 26 Apr 2021 22:36:33 +0000
Message-ID: <82410.c827186298@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827186298
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `setup.py` does have a specific mechanism for extension, but editing it to display the list of extensions seem to show that they are defined and go through the `cynthonize` call.

They definitely go through the ``cythonize`` call, as I observed while watching the build just now. They're even installed into the output ``/nix/store/...`` path:
![image](https://user-images.githubusercontent.com/10198051/116158969-69439a80-a6bd-11eb-9097-f468cb2f603b.png)

I suspect this is a similar issue I had while packaging ``python3Packages.qiskit-terra``. I think that pytest gets confused about the proper directory for the ``scikit-survival`` code, looks in ``/build/...`` for the cythonized files and doesn't find them, and then errors. 

A few suggestions:
* Add an import check for the cythonized file: ``pythonImportsCheck = [ ... "sksurv.tree._criterion" ];``
* Resolve the tests issue: Nominally, you might be able to force ``pytest`` to check the local directory last (``pytestFlagsArray = [ "--import-mode=append"];``), but I've had more luck copying the tests to a new directory and running pytest from it. E.g. https://github.com/drewrisinger/nur-packages/blob/7fbf633d8820eee1543b01b1a615d8ad37eb87ce/pkgs/python-modules/qiskit-aer/default.nix#L119-L128
