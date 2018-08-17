From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Fri, 17 Aug 2018 13:36:34 +0000
Message-ID: <44496.c413868327@nixpkgs.nixlore.dev>
In-Reply-To: <44496@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#issuecomment-413868327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabling hylafax (`services.hylafax.enable = true`) the service fails to start:

```
● hylafax-spool.service - HylaFAX spool area preparation
   Loaded: loaded (/nix/store/pcxnbf9qdn9w0fqrisfybpihy1c5z31z-unit-hylafax-spool.service/hylafax-spool.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2018-08-17 14:32:05 BST; 4min 17s ago
     Docs: man:hylafax-server(4)
  Process: 1142 ExecStart=/nix/store/8x88gkskijziagzkxsvil5jgnl49qpd1-unit-script-hylafax-spool-start (code=exited, status=1/FAILURE)
 Main PID: 1142 (code=exited, status=1/FAILURE)

Aug 17 14:32:05 turingmachine systemd[1]: Starting HylaFAX spool area preparation...
Aug 17 14:32:05 turingmachine 8x88gkskijziagzkxsvil5jgnl49qpd1-unit-script-hylafax-spool-start[1142]: cp: cannot stat '/nix/store/f69a1iijx3nir4c08pcdzvq9aqdfsd6j-hylafax-config-modems/*': No such file or directory
Aug 17 14:32:05 turingmachine systemd[1]: hylafax-spool.service: Main process exited, code=exited, status=1/FAILURE
Aug 17 14:32:05 turingmachine systemd[1]: hylafax-spool.service: Failed with result 'exit-code'.
Aug 17 14:32:05 turingmachine systemd[1]: Failed to start HylaFAX spool area preparation.

```
