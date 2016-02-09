From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: build wheel in separate function
Date: Tue, 09 Feb 2016 12:32:53 +0000
Message-ID: <12887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12887
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `buildPythonPackage` builds the wheel, installs it, tests the Python package and then discards the wheel. How about we keep the wheel and add it as `buildInput` to the function that installs and tests the Python package? 

For users this wouldn't make any difference, however, for Python developers it would; they wouldn't have to rebuild the wheels when just updating the `checkPhase` (which is often the case when "fixing" tests).
One disadvantage is that we have more garbage.

Furthermore, I think we also have to make a distinction at this point between `buildInputs` for actually building the wheel, and inputs for testing the installation of the package. Would `checkInputs` make sense to have?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12887
