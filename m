From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: polarssl extfile vulnerable to CVE-2015-1182
Date: Thu, 26 Feb 2015 04:49:28 +0000
Message-ID: <6568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6568
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xen expression fetches version 1.1.4 of polarssl as part of `xenExtfiles`. This version of PolarSSL is vulnerable to CVE-2015-1182. From NVD:

"The asn1_get_sequence_of function in library/asn1parse.c in PolarSSL 1.0 through 1.2.12 and 1.3.x through 1.3.9 does not properly initialize a pointer in the asn1_sequence linked list, which allows remote attackers to cause a denial of service (crash) or possibly execute arbitrary code via a crafted ASN.1 sequence in a certificate."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6568
