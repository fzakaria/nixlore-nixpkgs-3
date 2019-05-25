From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd-agent: 16.9.0-4001 -> 19.3.0-8959
Date: Sat, 25 May 2019 10:29:32 +0000
Message-ID: <61309.c495904994@nixpkgs.nixlore.dev>
In-Reply-To: <61309@nixpkgs.nixlore.dev>
References: <61309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61309#issuecomment-495904994
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I run the test locally, the agent restarts over and over:

```
gocd_agent# [  219.374789] systemd[1]: gocd-agent.service: Scheduled restart job, restart counter is at 4.
gocd_agent# [  219.377574] systemd[1]: Stopped GoCD Agent.
gocd_agent# [  219.380694] systemd[1]: Started GoCD Agent.
gocd_agent# [  219.746891] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: [Sat May 25 10:05:02 GMT 2019] Starting process:
gocd_agent# [  219.748384] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: [Sat May 25 10:05:02 GMT 2019]   Working directory    : /var/lib/go-agent
gocd_agent# [  219.750021] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: [Sat May 25 10:05:02 GMT 2019]   Application arguments: [-serverUrl, https://127.0.0.1:8154/go]
gocd_agent# [  219.756212] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: [Sat May 25 10:05:02 GMT 2019]            GoCD Version: 19.3.0-8959
gocd_agent# [  220.134281] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: Could not find file `config/agent-bootstrapper-logback.xml'. Attempting to load from classpath.
gocd_agent# [  220.136116] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: Using classpath resource `jar:onejar:lib/agent-bootstrapper-19.3.0-8959-classes.jar!/config/agent-bootstrapper-logback.xml'.
gocd_agent# [  220.517214] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: SLF4J: Class path contains multiple SLF4J bindings.
gocd_agent# [  220.518758] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: SLF4J: Found binding in [jar:onejar:lib/logback-classic-1.2.3.jar!/org/slf4j/impl/StaticLoggerBinder.class]
gocd_agent# [  220.521006] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: SLF4J: Found binding in [jar:file:/var/lib/go-agent/data/deps-c70875047c6215d7-agent-launcher.jar/logback-classic-1.2.3.jar!/org/slf4j/impl/StaticLoggerBinder.class]
gocd_agent# [  220.526965] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: SLF4J: See http://www.slf4j.org/codes.html#multiple_bindings for an explanation.
gocd_agent# [  220.585098] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: SLF4J: Actual binding is of type [ch.qos.logback.classic.util.ContextSelectorStaticBinder]
gocd_agent# [  220.603913] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: Could not find file `config/agent-launcher-logback.xml'. Attempting to load from classpath.
gocd_agent# [  220.605733] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: Using classpath resource `jar:file:/var/lib/go-agent/data/deps-c70875047c6215d7-agent-launcher.jar/agent-launcher-19.3.0-8959-classes.jar!/config/agent-launcher-logback.xml'.
gocd_agent# [  230.754302] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1097]: Already running agent launcher in this folder.
gocd_agent# [  241.800760] systemd[1]: gocd-agent.service: Main process exited, code=exited, status=173/n/a
gocd_agent# [  241.801840] systemd[1]: gocd-agent.service: Failed with result 'exit-code'.
gocd_agent# [  271.871831] systemd[1]: gocd-agent.service: Service RestartSec=30s expired, scheduling restart.
gocd_agent# [  271.875521] systemd[1]: gocd-agent.service: Scheduled restart job, restart counter is at 5.
gocd_agent# [  271.877586] systemd[1]: Stopped GoCD Agent.
gocd_agent# [  271.882729] systemd[1]: Started GoCD Agent.
gocd_agent# [  272.273748] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: [Sat May 25 10:05:55 GMT 2019] Starting process:
gocd_agent# [  272.275266] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: [Sat May 25 10:05:55 GMT 2019]   Working directory    : /var/lib/go-agent
gocd_agent# [  272.277025] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: [Sat May 25 10:05:55 GMT 2019]   Application arguments: [-serverUrl, https://127.0.0.1:8154/go]
gocd_agent# [  272.282185] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: [Sat May 25 10:05:55 GMT 2019]            GoCD Version: 19.3.0-8959
gocd_agent# [  272.662018] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: Could not find file `config/agent-bootstrapper-logback.xml'. Attempting to load from classpath.
gocd_agent# [  272.663806] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: Using classpath resource `jar:onejar:lib/agent-bootstrapper-19.3.0-8959-classes.jar!/config/agent-bootstrapper-logback.xml'.
gocd_agent# [  273.054640] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: SLF4J: Class path contains multiple SLF4J bindings.
gocd_agent# [  273.056229] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: SLF4J: Found binding in [jar:onejar:lib/logback-classic-1.2.3.jar!/org/slf4j/impl/StaticLoggerBinder.class]
gocd_agent# [  273.057992] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: SLF4J: Found binding in [jar:file:/var/lib/go-agent/data/deps-22350876eb6f4069-agent-launcher.jar/logback-classic-1.2.3.jar!/org/slf4j/impl/StaticLoggerBinder.class]
gocd_agent# [  273.065251] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: SLF4J: See http://www.slf4j.org/codes.html#multiple_bindings for an explanation.
gocd_agent# [  273.126405] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: SLF4J: Actual binding is of type [ch.qos.logback.classic.util.ContextSelectorStaticBinder]
gocd_agent# [  273.144871] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: Could not find file `config/agent-launcher-logback.xml'. Attempting to load from classpath.
gocd_agent# [  273.146574] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: Using classpath resource `jar:file:/var/lib/go-agent/data/deps-22350876eb6f4069-agent-launcher.jar/agent-launcher-19.3.0-8959-classes.jar!/config/agent-launcher-logback.xml'.
gocd_agent# [  283.292279] ksv8q94kadpp60pd27vjf7mlv9kk3l6d-unit-script-gocd-agent-start[1143]: Already running agent launcher in this folder.
gocd_agent# [  294.338727] systemd[1]: gocd-agent.service: Main process exited, code=exited, status=173/n/a
gocd_agent# [  294.339889] systemd[1]: gocd-agent.service: Failed with result 'exit-code'.
```

I'm not sure what is different from my nixops setup but I will try to figure it out.
