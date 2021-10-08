From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Fri, 08 Oct 2021 07:18:12 +0000
Message-ID: <85039.c938405134@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-938405134
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: software builds and runs. Test has the following output:
```
vm-test-run-rasdaemon> machine # [    6.275189] rasdaemon[892]: rasdaemon: ras:mc_event event disabled
vm-test-run-rasdaemon> machine # [    6.278076] rasdaemon[892]: rasdaemon: ras:aer_event event disabled
vm-test-run-rasdaemon> machine # [    6.280894] rasdaemon[892]: rasdaemon: mce:mce_record event disabled
vm-test-run-rasdaemon> machine # [    6.281696] rasdaemon[892]: rasdaemon: ras:extlog_mem_event event disabled
vm-test-run-rasdaemon> machine # [    6.285062] rasdaemon[892]: rasdaemon: ras:non_standard_event event disabled
vm-test-run-rasdaemon> machine # [    6.287613] rasdaemon[892]: rasdaemon: devlink:devlink_health_report event disabled
vm-test-run-rasdaemon> machine # [    6.290071] rasdaemon[892]: rasdaemon: block:block_rq_complete event disabled
vm-test-run-rasdaemon> machine # [    6.291779] rasdaemon[892]: rasdaemon: Can't write to set_event
vm-test-run-rasdaemon> machine # [    6.293090] dhcpcd[878]: eth0: deleting route to 10.0.2.0/24
vm-test-run-rasdaemon> machine # [    6.295242] systemd[1]: Stopping the RAS logging daemon...
vm-test-run-rasdaemon> machine # [    6.296357] rasdaemon[671]: rasdaemon: Recevied signal=15
vm-test-run-rasdaemon> machine # [    6.297358] rasdaemon[671]: overriding event (1180) ras:mc_event with new print handler
vm-test-run-rasdaemon> machine # [    6.298382] rasdaemon[671]: overriding event (1177) ras:aer_event with new print handler
vm-test-run-rasdaemon> machine # [    6.299379] rasdaemon[671]: overriding event (1178) ras:non_standard_event with new print handler
vm-test-run-rasdaemon> machine # [    6.299974] rasdaemon[671]: overriding event (110) mce:mce_record with new print handler
vm-test-run-rasdaemon> machine # [    6.300584] rasdaemon[671]: overriding event (1181) ras:extlog_mem_event with new print handler
vm-test-run-rasdaemon> machine # [    6.301494] rasdaemon[671]: overriding event (1265) net:net_dev_xmit_timeout with new print handler
vm-test-run-rasdaemon> machine # [    6.302305] rasdaemon[671]: overriding event (1274) devlink:devlink_health_report with new print handler
vm-test-run-rasdaemon> machine # [    6.302938] rasdaemon[671]: overriding event (1039) block:block_rq_complete with new print handler
vm-test-run-rasdaemon> machine # [    6.303781] rasdaemon[671]: Calling ras_mc_event_opendb()
vm-test-run-rasdaemon> machine # [    6.304270] rasdaemon[671]: Calling ras_mc_event_closedb()
vm-test-run-rasdaemon> machine # [    6.305084] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[894]: No rules
vm-test-run-rasdaemon> machine # [    6.305827] dhcpcd[878]: eth0: deleting default route via 10.0.2.2
vm-test-run-rasdaemon> machine # [    6.306822] systemd[1]: reload-systemd-vconsole-setup.service: Deactivated successfully.
vm-test-run-rasdaemon> machine # [    6.307859] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: enabled 0
vm-test-run-rasdaemon> machine # [    6.308417] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: failure 1
vm-test-run-rasdaemon> machine # [    6.308972] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: pid 0
vm-test-run-rasdaemon> machine # [    6.309513] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: rate_limit 0
vm-test-run-rasdaemon> machine # [    6.310129] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: backlog_limit 64
vm-test-run-rasdaemon> machine # [    6.310790] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: lost 0
vm-test-run-rasdaemon> machine # [    6.311399] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: backlog 0
vm-test-run-rasdaemon> machine # [    6.311963] ahx2l32ys40zhm4v6aca3k2mzkzi2p1i-audit-stop[900]: backlog_wait_time 60000
```
