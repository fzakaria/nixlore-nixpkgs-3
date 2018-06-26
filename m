From: "pandaman64" <kointosudesuyo@infoseek.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qiskit: fix build
Date: Tue, 26 Jun 2018 08:00:00 +0000
Message-ID: <42606.patch.3a2e601efd8d@nixpkgs.nixlore.dev>
In-Reply-To: <42606@nixpkgs.nixlore.dev>
References: <42606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42606/commits/3a2e601efd8d43ad35e5340aeb6b815086229d84
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/qiskit/setup.py.patch | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/setup.py.patch b/pkgs/development/python-modules/qiskit/setup.py.patch
index bb7cb71ae098..9c4224ce64c6 100644
--- a/pkgs/development/python-modules/qiskit/setup.py.patch
+++ b/pkgs/development/python-modules/qiskit/setup.py.patch
@@ -1,19 +1,21 @@
 --- a/setup.py
 +++ b/setup.py
-@@ -28,11 +28,11 @@ from setuptools.dist import Distribution
+@@ -18,13 +18,13 @@ from setuptools.dist import Distribution
  
  requirements = [
-     "IBMQuantumExperience>=1.8.29",
+     "IBMQuantumExperience>=1.9.2",
 -    "matplotlib>=2.1,<2.2",
 -    "networkx>=2.0,<2.1",
 -    "numpy>=1.13,<1.15",
 -    "ply==3.10",
--    "scipy>=0.19,<1.1",
+-    "scipy>=0.19,<1.2",
+-    "sympy>=1.0,<1.2",
+-    "pillow>=4.2.1,<5.2"
 +    "matplotlib>=2.1",
 +    "networkx>=2.0",
 +    "numpy>=1.13",
 +    "ply>=3.10",
 +    "scipy>=0.19",
-     "sympy>=1.0",
-     "pillow>=4.2.1"
++    "sympy>=1.0",
++    "pillow>=4.2.1"
  ]
