From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Sun, 27 Jan 2019 12:31:59 +0000
Message-ID: <54000.c457913893@nixpkgs.nixlore.dev>
In-Reply-To: <54000@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#issuecomment-457913893
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I have tested the following:

- AP creation
  - [x] without passphrase
  - [x] with passphrase
  - [x] SHARE_METHOD
    - [x] nat
    - [x] bridge
    - [x] none
  - [ ] ISOLATE_CLIENTS
  - [x] HIDDEN
- dnsmasq-related
  - [x] ETC_HOSTS
  - [ ] additional hosts (`-e` flag)
  - [x] MAC_FILTER / MAC_FILTER_ACCEPT
- usage without network manager
  - [x] AP creation (no need to retest all the options above, because `nmcli` is used only to set/unset the unmanaged status)
- other
  - ~~[x] `--list-running` / `--list-clients` / `--stop`~~ (does not work anymore)
