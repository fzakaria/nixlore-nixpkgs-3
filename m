From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Fri, 06 Mar 2020 11:37:23 +0000
Message-ID: <70949.c595729975@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-595729975
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fadenb, my running config is as follows:
```nix
journalbeat = mkIf cfg.publishLogs.enable {
  enable = true;
  extraConfig = ''
    journalbeat.inputs:
      - paths: []
        seek: cursor
        include_matches:
          - "systemd.unit=postfix.service"
    output:
      logstash:
        enabled: true
        hosts: ["${cfg.publishLogs.destination}:5044"]

    logging.to_files: false
  '';
};
```
