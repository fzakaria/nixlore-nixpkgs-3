From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Linux Integrity Management NixOS module
Date: Thu, 07 Jan 2016 14:37:37 +0000
Message-ID: <12036.c169681210@nixpkgs.nixlore.dev>
In-Reply-To: <12036@nixpkgs.nixlore.dev>
References: <12036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12036#issuecomment-169681210
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Unfortunately, I can't tell you right away what was missing. I probably would have to work through the documentation again as well. But I think if you would look at the documentation of the ima-evm-utils, then you'll quickly see where I derived the module from. Also, there seems to be a good documentation for IMA/EVM in a Gentoo wiki, if I recall correctly---at least it was helpful to me ;).

About the kernel IMA flags, they would have to be enabled through of the appropriate module options. I don't know how many of them could be absorbed in the default kernel configuration to maybe avoid the custom kernel compilation. The list of flags that I was playing with back then is below.

Hope that helps ;). What's your current plan? What are you trying to achieve?

INTEGRITY y
INTEGRITY_SIGNATURE y
INTEGRITY_ASYMMETRIC_KEYS y
IMA y
IMA_MEASURE_PCR_IDX 10
IMA_LSM_RULES y
IMA_NG_TEMPLATE y
IMA_DEFAULT_TEMPLATE "ima-ng"
IMA_DEFAULT_HASH_SHA256 y
IMA_DEFAULT_HASH "sha256"
IMA_APPRAISE y
EVM y
EVM_ATTR_FSUUID y

KEYS y
PERSISTENT_KEYRINGS y
BIG_KEYS y
TRUSTED_KEYS y
ENCRYPTED_KEYS y

TCG_TIS y
TCG_TPM y
INTEL_TXT y

X509_CERTIFICATE_PARSER y
#IMA_APPRAISE_ROOTFS y
#IMA_APPRAISE_SIGNED_INIT y
#IMA_TRUSTED_KEYRING y
#IMA_LOAD_X509 y
#IMA_X509_PATH "/etc/keys/x509_ima.der"
