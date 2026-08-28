From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] garnet: 2.2.4 -> 2.2.15
Date: Fri, 28 Aug 2026 20:54:27 +0000
Message-ID: <557507.patch.31362c6c9e17@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/31362c6c9e17b101bb34a2097ef6834923283616
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205427.9-DerS-7SIAfimk6duVPeCOlKHsE4O3HXAqln3D7SUg@z>

---
 pkgs/by-name/ga/garnet/deps.json   | 251 ++++++++++++++++++++---------
 pkgs/by-name/ga/garnet/package.nix |   4 +-
 2 files changed, 175 insertions(+), 80 deletions(-)

diff --git a/pkgs/by-name/ga/garnet/deps.json b/pkgs/by-name/ga/garnet/deps.json
index dc15a850a57b..f1086095b606 100644
--- a/pkgs/by-name/ga/garnet/deps.json
+++ b/pkgs/by-name/ga/garnet/deps.json
@@ -1,28 +1,33 @@
 [
+  {
+    "pname": "Apache.Arrow",
+    "version": "22.1.0",
+    "hash": "sha256-g16EEX6lyK/O9MlN79klVuANhct5fwnk0TlaSJxUyp8="
+  },
   {
     "pname": "Azure.Core",
-    "version": "1.49.0",
-    "hash": "sha256-ZLd8vl1QNHWYMOAx/ciDUNNfMGu2DFIfw37+FwiGI/4="
+    "version": "1.53.0",
+    "hash": "sha256-zipwAcBBWNCb1uV3tUWOIwwQfYYeuEAWv1P8agCyqG8="
   },
   {
     "pname": "Azure.Core",
-    "version": "1.50.0",
-    "hash": "sha256-8Pjz0/2wTLK5uY7G5qrxQr4CsmrjiR8gL4g6zJymj5s="
+    "version": "1.60.0",
+    "hash": "sha256-mn3fR5TJDTCZrPfqzz2ZNeIKYs9arMh+r02ST9MsoPw="
   },
   {
     "pname": "Azure.Identity",
-    "version": "1.17.0",
-    "hash": "sha256-ewFwqmJ6XKezk2f0xwX2CRKpeBfHFaLg+XbrPJxhc0Q="
+    "version": "1.21.0",
+    "hash": "sha256-R3EuEfUBaqVWF7QzC4lD5O8fsfmHW7tYV66fyu7leg0="
   },
   {
     "pname": "Azure.Storage.Blobs",
-    "version": "12.27.0",
-    "hash": "sha256-Ag8kMe/NBfq+HSchFzm0VAAo9xVnrKHFHUjbQ4KpSh0="
+    "version": "12.30.2",
+    "hash": "sha256-X3eIQTRACS/vZH2Hg4+DuRbixaBZcnDzyEXm9WuSMtA="
   },
   {
     "pname": "Azure.Storage.Common",
-    "version": "12.26.0",
-    "hash": "sha256-GPiEPi/caj5z2cMFP5TUx/Jrj/zXZmA/xqC9CEoI+qQ="
+    "version": "12.29.1",
+    "hash": "sha256-L6BZnVrXps0GxkHSscx1NhxTI7wzJ9AHq3Qt4guOjqo="
   },
   {
     "pname": "CommandLineParser",
@@ -31,177 +36,267 @@
   },
   {
     "pname": "diskann-garnet",
-    "version": "8.0.0",
-    "hash": "sha256-KliiKj8atdH/71Dgh+hK2odKxZuCqUT4/gjX68aBoUY="
+    "version": "9.0.0",
+    "hash": "sha256-K2vzQ3HOAUG7+WpjIO2eC4qLh3kXysk72Gl4EMhsST0="
   },
   {
     "pname": "KeraLua",
-    "version": "1.4.9",
-    "hash": "sha256-xR8Ram6RX6B2kd+KYpa6URIzOW6SGrKLU33yi1nv5UU="
+    "version": "1.4.11",
+    "hash": "sha256-Y0jwi55yGYzgD5afMrSl8ShKL6rjeWXwjHwTJMLrwdw="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "8.0.0",
-    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+    "version": "10.0.3",
+    "hash": "sha256-+wTcmczUD1qSnnWZ1miijr62/glcRbNWRpEZh/OBU2g="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "10.0.9",
+    "hash": "sha256-grzyENbFc7Ct0dgmUgSn1Tr3ndM1fdlQGiSBLzYtC9c="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.2",
+    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.5",
-    "hash": "sha256-6rOmJD7Jzq5MPLDd1aV+7gCQwIM9j4c+iT1pGea/daI="
+    "version": "11.0.0",
+    "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.5",
-    "hash": "sha256-DNK+lL2jeHFYyd43zfgVY32UskEfQ4YsTapztuQbYwo="
+    "version": "10.0.3",
+    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-pliaksEAQdxyPURUVSlXpfF3LzJB93zHaeEDsaF5QJE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "11.0.0",
+    "hash": "sha256-QI6W7Q7AGcnKVO8rMMesnekebcBmKMVoHSqXYcGL2Fs="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.5",
-    "hash": "sha256-cVG2NEW1rgLfeq/Gnh/XXqzDx2Tt8ecvgCAB4uFzcQo="
+    "version": "11.0.0",
+    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.5",
-    "hash": "sha256-ofDRirUV9XLSz4oksCqErwBJFtAieHACFfyZukHKFng="
+    "version": "11.0.0",
+    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-YzQpGAsrjLU18s016LmM7DMJKml0MzKl1bPPYJ/erEk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.5",
-    "hash": "sha256-KrP+hE3gk7pATbJYZsJ1LHiXjzLA+ntHW7G/VGgHk2g="
+    "version": "11.0.0",
+    "hash": "sha256-K7m6RKsAPGR7Mj4simMrLi7VTXNTRjQOHqd4fq838nA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-OoBCatkSA+QWbMfyFxeuEOIHb04ukPH32gNfCUsar2M="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-slMiJSmykMXcy0pu/uvoCaOw7BiyBUZQWZ216ERhZok="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-d8zXyTfgVdok+Cgg5EC04DH4iPQtLxlU9CsGy5+dr6s="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-wbVJw22JPxh8YXSeXCQdrbYE4ofPi0h6O8ZN/gyQ6CE="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.5",
-    "hash": "sha256-4gVrKZfo/YHZKgKNsgGZZYqa79XWK9wDUuiVfguUV6U="
+    "version": "11.0.0",
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.5",
-    "hash": "sha256-e3A/l+II+n+D7/OPwjdyQM1IBtKHfHeIdlkJmuRw77w="
+    "version": "10.0.3",
+    "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+    "version": "10.0.9",
+    "hash": "sha256-su2q/OZuG7nB3wnUTVcimy3oHSdetFh4hhmjI3f/ym8="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.3",
-    "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
+    "version": "11.0.0",
+    "hash": "sha256-i/LiRISAIagVAuNC164oL2DwTJ1XqMTi6lIZKTlB/HE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
-    "version": "10.0.5",
-    "hash": "sha256-yp0WZcCm+SAkMP9U/B3Dg/v282pFMXbZHVzAp2GLGwA="
+    "version": "11.0.0",
+    "hash": "sha256-2W57ohN/0jhMVS7VgbDpGlL1nJKETcxv/vbRQRZGKk8="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Console",
-    "version": "10.0.5",
-    "hash": "sha256-Epf70cMofVjqKQxTTgsmNNRW8YcpHj5c80nX8cJTv40="
+    "version": "11.0.0",
+    "hash": "sha256-KD6YZy1dfkiibadtaQCMZcgxOd/+eR3KB3jhs3n4oOw="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.5",
-    "hash": "sha256-nw+m6VWXjmaBqZ1aH/l9SR9Oy62N9dmiMKloJ78kxv8="
+    "version": "10.0.9",
+    "hash": "sha256-/fc1g1SDJI81nOZRS7W4LZIAC0ssmasqaWhgJK+9rRs="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "11.0.0",
+    "hash": "sha256-vzIRLnhnaLpu0H9KhN7SzoHZ0xbjwPVqSU9PdeH2GKU="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.5",
-    "hash": "sha256-VQPPvrvYWY/QpmilerCyTNLVejWeBE9mHtGTMOxXUlg="
+    "version": "11.0.0",
+    "hash": "sha256-/BL3lsMOiDomHIH8A8b3t1TkyLjyeL6XfFnQc5Ehe3U="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.9",
+    "hash": "sha256-WEPtmlEexm6QSFR4ITlBHuUD5/bqMfecOxFe5hkbAPU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.5",
-    "hash": "sha256-uvrur+0dg4zAAQcpLkkhPA77ST0tA3+EpGdDlCckC+E="
+    "version": "11.0.0",
+    "hash": "sha256-mlDTa1dSIt73IcNrq66s4rCvb2AHZx+uDskAilraORM="
   },
   {
     "pname": "Microsoft.Identity.Client",
-    "version": "4.76.0",
-    "hash": "sha256-v5/iulShs0yMHvNoRo/pbDVYu3tOl9Y7kovSKJbgQnc="
+    "version": "4.89.0",
+    "hash": "sha256-N5qbkVFHKnyykPtN8JLYL4QP4aeZxK4TN8q8JJg3dD4="
+  },
+  {
+    "pname": "Microsoft.Identity.Client.Extensions.Msal",
+    "version": "4.83.1",
+    "hash": "sha256-t4hG5KSzfBfhfZ7dJDBS2wr7v2nnDwRjPs78ZziM/b8="
   },
   {
     "pname": "Microsoft.Identity.Client.Extensions.Msal",
-    "version": "4.76.0",
-    "hash": "sha256-OCt+XN0tt1URnn0Wh7y19YCNo3ViG5th9HAa6GusFeE="
+    "version": "4.84.2",
+    "hash": "sha256-uWEQFyhstCu9XzxuVd327KZI+6hCbXlfQDDW4QrfPCc="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "6.35.0",
-    "hash": "sha256-bxyYu6/QgaA4TQYBr5d+bzICL+ktlkdy/tb/1fBu00Q="
+    "version": "8.14.0",
+    "hash": "sha256-bkCuz1Wj56N+LHWLvHKLcCtIRqBK+3k5vD2qfB7xXKk="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.17.0",
-    "hash": "sha256-AU+EMOZArc3rTdsnKYzAufFAtspuYQM3XYi8/VsQAio="
+    "version": "8.25.0",
+    "hash": "sha256-N+0/hasUF6fGSfxsy4PsWSoU91RFBrON9CqMVwgiA64="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.17.0",
-    "hash": "sha256-MH7vdhCNAae32p6UTvaDtmyvFDxa/W71qTsEQ6yC9xM="
+    "version": "8.25.0",
+    "hash": "sha256-MOj90SXhZEYOTAdPzySYr7rcamwe5pWH+1iXXXPQ/WA="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.17.0",
-    "hash": "sha256-IM6jsPMz+l9JA0cye/v2ke51xlfP0u5HtWBqc2aKDYM="
+    "version": "8.25.0",
+    "hash": "sha256-ZqX/gDP6Lk2ARDxV5LkgqGfQBXecQtqhod88bctTyc4="
   },
   {
     "pname": "Microsoft.IdentityModel.Protocols",
-    "version": "8.17.0",
-    "hash": "sha256-T2Prc5tynPw9VY8gFBq7lqTrBlLGH63PdEE6G+2NkSk="
+    "version": "8.25.0",
+    "hash": "sha256-R21EuY7e1bHysoVwpwXZ17/cLnorHNI2B8TlS66DlFU="
   },
   {
     "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
-    "version": "8.17.0",
-    "hash": "sha256-jBY4s5PYGSDaAqX24pJS4lTQWULw6ftkz/AunrqQ0Cg="
+    "version": "8.25.0",
+    "hash": "sha256-mYOJ26hsUA+YlhtR+PLH5zY7cjgucLSKVedwR3H2W+Q="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.17.0",
-    "hash": "sha256-XcA0KXJbqMWt0I5LuHHMRLpgVQ18KcBej1BoySHeA1A="
+    "version": "8.25.0",
+    "hash": "sha256-PiyWX/ox4jpK/dx3rRJc0PQWn9g/53cMLQJQfGBesuI="
   },
   {
     "pname": "Microsoft.IdentityModel.Validators",
-    "version": "8.17.0",
-    "hash": "sha256-kmYad8WDMK9lZQBOCrsu3HuzXCbD+oQmRcOZU9++VPI="
+    "version": "8.25.0",
+    "hash": "sha256-YFYsXdSGvO4OqMYdq3S409hV4op8N24M89+quXmfpSQ="
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Analyzers",
-    "version": "17.14.15",
-    "hash": "sha256-wv0Hi7pjPYeSwDFyaa8baIOyiUraVfudmVtpm0okoYU="
+    "version": "18.12.1",
+    "hash": "sha256-w56NzryD6tJs0j6PaWCO94mnr2+cf42xdCqSdeH6ezI="
   },
   {
     "pname": "System.ClientModel",
-    "version": "1.7.0",
-    "hash": "sha256-R9tHPr+rDvwaS1RQUHVZHTnmAL9I79OvixuZ2Thp9rw="
+    "version": "1.10.0",
+    "hash": "sha256-TVrfx/IagmiZHd3HIrkwlIF/9rbbIONUeqOpamI68Vs="
   },
   {
     "pname": "System.ClientModel",
-    "version": "1.8.0",
-    "hash": "sha256-ZWVhuw3IRk9rZXkXERhesEET2KMMzHjUH/HDI288WK8="
+    "version": "1.14.0",
+    "hash": "sha256-r0vVFXVIk+dUicWBhsVBDUsvnrLZKbRWHuH4bprcnS8="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "11.0.0",
+    "hash": "sha256-FuaU6DqW2p4n4VA4sQwKN6h2BUMyh8tGT8TR+eRZdkc="
   },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "8.17.0",
-    "hash": "sha256-DmAmWVosgwWlKGJm/0wFVbeV19YD2rT+gp8utjY0n0Q="
+    "version": "8.25.0",
+    "hash": "sha256-1QjlNLZjA+2HuHKTSYBXbTS7QXo3jZBusMR6iVf9DzU="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.1",
-    "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
+    "version": "10.0.9",
+    "hash": "sha256-DjQNrB0BGxnzZ2zE72C2E94xRFmcJLsM3sbLbiQOHPs="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.0",
+    "hash": "sha256-RDfyf6WjPb7p48eWMEabui+Wy54gDa5nBljDD4/NqUE="
   },
   {
     "pname": "System.Memory.Data",
-    "version": "8.0.1",
-    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
+    "version": "10.0.3",
+    "hash": "sha256-HefKyCuNJ7bONOVqGi2WScG6XIoFyfGSwTQM9Ol06+U="
+  },
+  {
+    "pname": "System.Memory.Data",
+    "version": "10.0.9",
+    "hash": "sha256-YG/jwFNDCP9VD35Ap18tQGyQmPlbSdA7Ut3gilMSglc="
   },
   {
     "pname": "System.Numerics.Tensors",
-    "version": "10.0.5",
-    "hash": "sha256-psWBXBfetquCOYPsbooxhef1Wi4TlwnPVRarSHBixKw="
+    "version": "11.0.0",
+    "hash": "sha256-VOTXXIXBMemZd2SYU3F1DtozoN6b8C1svajtaktPJYI="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "4.5.0",
     "hash": "sha256-Z+X1Z2lErLL7Ynt2jFszku6/IgrngO3V1bSfZTBiFIc="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.0",
+    "hash": "sha256-FYVZBByV2Yb2jgmuYXkdxWFeFEU/uTgKBu1jjnmH4VE="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "11.0.0",
+    "hash": "sha256-A/XJFdUNDZYBNUw+Up5AllWBhmB1u73fdWtBZIQqCA0="
   }
 ]
diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
index a3fc647bb91e..3740630ca2ed 100644
--- a/pkgs/by-name/ga/garnet/package.nix
+++ b/pkgs/by-name/ga/garnet/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "garnet";
-  version = "2.2.4";
+  version = "2.2.15";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "garnet";
     tag = "v${version}";
-    hash = "sha256-eGB1dZdbaedL+na1r9nYrQALF31qyFhpPhlo10rPHU0=";
+    hash = "sha256-+9TDGBZ3EHQlv33+og9pVeuYG5UlfXfyWXmExsKLzm0=";
   };
 
   projectFile = "main/GarnetServer/GarnetServer.csproj";
