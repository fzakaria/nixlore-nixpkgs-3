From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Wed, 11 Jul 2018 22:32:24 +0000
Message-ID: <39232.rc201860203@nixpkgs.nixlore.dev>
In-Reply-To: <39232.rc201859569@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev> <39232.rc201859569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#discussion_r201860203
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -363,14 +422,9 @@ in
> [...]
> -        # https://wiki.mozilla.org/Security/Guidelines/OpenSSH#Modern_.28OpenSSH_6.7.2B.29
> -
> -        KexAlgorithms curve25519-sha256@libssh.org,diffie-hellman-group-exchange-sha256
> -        Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
> -        MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128@openssh.com
> +        KexAlgorithms ${concatStringsSep "," cfg.kexAlgorithms}
> +        Ciphers ${concatStringsSep "," cfg.ciphers}
> +        MACs ${concatStringsSep "," cfg.macs}

They won't need to, from `man ssh_config`:

```
       KexAlgorithms
              Specifies the available  KEX  (Key  Exchange)  algo‐
              rithms.   Multiple  algorithms  must  be comma-sepa‐
              rated.  Alternately if the  specified  value  begins
              with  a  `+'  character,  then the specified methods
              will be appended  to  the  default  set  instead  of
              replacing  them.  If the specified value begins with
              a `-' character, then the specified methods (includ‐
              ing  wildcards) will be removed from the default set
              instead of replacing them.  The default is:

              curve25519-sha256,curve25519-sha256@libssh.org,
              ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-
              sha2-nistp521,
              diffie-hellman-group-exchange-sha256,
              diffie-hellman-group-exchange-sha1,
              diffie-hellman-group14-sha1

              The  list  of  available key exchange algorithms may
              also be obtained using Qq ssh -Q kex .

       Ciphers
              Specifies the ciphers allowed  and  their  order  of
              preference.   Multiple  ciphers  must be comma-sepa‐
              rated.  If the specified value  begins  with  a  `+'
              character,   then  the  specified  ciphers  will  be
              appended to the default  set  instead  of  replacing
              them.   If  the  specified  value  begins with a `-'
              character, then  the  specified  ciphers  (including
              wildcards)  will  be  removed  from  the default set
              instead of replacing them.

              The supported ciphers are:

              3des-cbc
              aes128-cbc
              aes192-cbc
              aes256-cbc
              aes128-ctr
              aes192-ctr
              aes256-ctr
              aes128-gcm@openssh.com
              aes256-gcm@openssh.com
              chacha20-poly1305@openssh.com

              The default is:

              chacha20-poly1305@openssh.com,
              aes128-ctr,aes192-ctr,aes256-ctr,
              aes128-gcm@openssh.com,aes256-gcm@openssh.com,
              aes128-cbc,aes192-cbc,aes256-cbc

       MACs   Specifies  the  MAC  (message  authentication  code)
              algorithms in order of preference.   The  MAC  algo‐
              rithm is used for data integrity protection.  Multi‐
              ple algorithms  must  be  comma-separated.   If  the
              specified  value  begins  with a `+' character, then
              the specified algorithms will  be  appended  to  the
              default set instead of replacing them.  If the spec‐
              ified value begins with a `-'  character,  then  the
              specified  algorithms  (including wildcards) will be
              removed from the default set  instead  of  replacing
              them.

              The  algorithms  that  contain Qq -etm calculate the
              MAC after encryption (encrypt-then-mac).  These  are
              considered safer and their use recommended.

              The default is:

              umac-64-etm@openssh.com,umac-128-etm@openssh.com,
              hmac-sha2-256-etm@openssh.com,hmac-
              sha2-512-etm@openssh.com,
              hmac-sha1-etm@openssh.com,
              umac-64@openssh.com,umac-128@openssh.com,
              hmac-sha2-256,hmac-sha2-512,hmac-sha1

              The list of available MAC  algorithms  may  also  be
              obtained using Qq ssh -Q mac .

```
