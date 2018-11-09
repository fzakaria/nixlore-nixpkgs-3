From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Fri, 09 Nov 2018 13:51:53 +0000
Message-ID: <49817.rc232258851@nixpkgs.nixlore.dev>
In-Reply-To: <49817.patch.d45590b839f5@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev> <49817.patch.d45590b839f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#discussion_r232258851
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -371,6 +371,8 @@ in
>      postPatch = ''
>        substituteInPlace lib/rbreadline.rb \
>          --replace 'infocmp' '${ncurses.dev}/bin/infocmp'
> +
> +      export HOME=$TEMPDIR

Mhm, no idea what I tested actually, maybe your patch even work before?

Nevertheless, the following does now work. It is a bit more general
since it will also work if something else is using `metasploit-framework` in its dependency closure.


```diff
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index dc8643adec8..e7d1156acff 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -226,6 +226,12 @@ in
     '';
   };

+  metasploit-framework = attrs: {
+    preInstall = ''
+      export HOME=$TMPDIR
+    '';
+  };
+
   msgpack = attrs: {
     buildInputs = [ msgpack ];
   };
@@ -371,8 +377,6 @@ in
     postPatch = ''
       substituteInPlace lib/rbreadline.rb \
         --replace 'infocmp' '${ncurses.dev}/bin/infocmp'
-
-      export HOME=$TEMPDIR
     '';
   };
```

proof:

```console
$ msfconsole
/nix/store/faki24ajn5xawxxlpb7yz79cz3aflwy0-ruby2.5.3-rbnacl-4.0.2/lib/ruby/gems/2.5.0/gems/rbnacl-4.0.2/lib/rbnacl.rb:3: warning: already initialized constant RBNACL_LIBSODIUM_GEM_LIB_PATH
/nix/store/k0am0cicdcb4bg25ird59xjvkhf8s3is-ruby2.5.3-rbnacl-libsodium-1.0.13/lib/ruby/gems/2.5.0/gems/rbnacl-libsodium-1.0.13/lib/rbnacl/libsodium.rb:13: warning: previous definition of RBNACL_LIBSODIUM_GEM_LIB_PATH was here

  +-------------------------------------------------------+
  |  METASPLOIT by Rapid7                                 |
  +---------------------------+---------------------------+
  |      __________________   |                           |
  |  ==c(______(o(______(_()  | |""""""""""""|======[***  |
  |             )=\           | |  EXPLOIT   \            |
  |            // \\          | |_____________\_______    |
  |           //   \\         | |==[msf >]============\   |
  |          //     \\        | |______________________\  |
  |         // RECON \\       | \(@)(@)(@)(@)(@)(@)(@)/   |
  |        //         \\      |  *********************    |
  +---------------------------+---------------------------+
  |      o O o                |        \'\/\/\/'/         |
  |              o O          |         )======(          |
  |                 o         |       .'  LOOT  '.        |
  | |^^^^^^^^^^^^^^|l___      |      /    _||__   \       |
  | |    PAYLOAD     |""\___, |     /    (_||_     \      |
  | |________________|__|)__| |    |     __||_)     |     |
  | |(@)(@)"""**|(@)(@)**|(@) |    "       ||       "     |
  |  = = = = = = = = = = = =  |     '--------------'      |
  +---------------------------+---------------------------+


       =[ metasploit v4.16.1-dev                          ]
+ -- --=[ 1678 exploits - 961 auxiliary - 296 post        ]
+ -- --=[ 495 payloads - 40 encoders - 9 nops             ]
+ -- --=[ Free Metasploit Pro trial: http://r-7.co/trymsp ]

msf >
```
