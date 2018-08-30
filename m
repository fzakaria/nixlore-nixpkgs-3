From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog version 6: datadog API keys are not being used/are empty.
Date: Thu, 30 Aug 2018 09:13:42 +0000
Message-ID: <45739.c417248838@nixpkgs.nixlore.dev>
In-Reply-To: <45739@nixpkgs.nixlore.dev>
References: <45739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45739#issuecomment-417248838
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the core of the issue is that there is no support for NixOps `deployment.keys`. As a result there is a race condition in making the keys available. What is supposed to happen is that systemd waits for the key file to be present and then it would try to start the datadog-agent. In the current module, not such dependency is defined so that would have to be done by the user. 
 
```
 {
      datadog-agent = makeService {
        description = "Datadog agent monitor";
        preStart = ''
          chown -R datadog: /etc/datadog-agent
          rm -f /etc/datadog-agent/auth_token
        '';
        script = ''
          export DD_API_KEY=$(head -n 1 ${cfg.apiKeyFile})
          exec ${datadogPkg}/bin/agent start -c /etc/datadog-agent/datadog.yaml
        '';
        serviceConfig.PermissionsStartOnly = true;
      };
```
