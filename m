From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add ModSecurity Nginx Connector
Date: Sat, 13 Aug 2022 13:29:25 +0000
Message-ID: <28545.c1214160142@nixpkgs.nixlore.dev>
In-Reply-To: <28545@nixpkgs.nixlore.dev>
References: <28545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28545#issuecomment-1214160142
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbourdeauducq example configurations:
```
  nixpkgs.overlays = [
    (self: super: {
      nginx = super.nginx.override {
        withDebug = false;
        withStream = false;
        modules = [
          ...
          pkgs.nginxModules.modsecurity-nginx
          ...
        ];
      };
    })
  ];

  environment.etc."modsecurity/modsecurity_includes.conf".text = ''
    Include /etc/modsecurity/modsecurity.conf
    Include /etc/modsecurity/crs-setup.conf
    Include ${pkgs.modsecurity-crs}/rules/*.conf
  '';

  environment.etc."modsecurity/modsecurity.conf".text = ''
    SecRuleEngine On
    SecRequestBodyAccess On
    SecRule REQUEST_HEADERS:Content-Type "(?:application(?:/soap\+|/)|text/)xml" \
        "id:'200000',phase:1,t:none,t:lowercase,pass,nolog,ctl:requestBodyProcessor=XML"
    SecRule REQUEST_HEADERS:Content-Type "application/json" \
        "id:'200001',phase:1,t:none,t:lowercase,pass,nolog,ctl:requestBodyProcessor=JSON"
    SecRequestBodyLimit 13107200
    SecRequestBodyNoFilesLimit 131072
    SecRequestBodyLimitAction Reject
    SecRule REQBODY_ERROR "!@eq 0" \
        "id:'200002', phase:2,t:none,log,deny,status:400,msg:'Failed to parse request body.',logdata:'%{reqbody_error_msg}',severity:2"
    SecRule MULTIPART_STRICT_ERROR "!@eq 0" \
        "id:'200003',phase:2,t:none,log,deny,status:400, \
        msg:'Multipart request body failed strict validation: \
        PE %{REQBODY_PROCESSOR_ERROR}, \
        BQ %{MULTIPART_BOUNDARY_QUOTED}, \
        BW %{MULTIPART_BOUNDARY_WHITESPACE}, \
        DB %{MULTIPART_DATA_BEFORE}, \
        DA %{MULTIPART_DATA_AFTER}, \
        HF %{MULTIPART_HEADER_FOLDING}, \
        LF %{MULTIPART_LF_LINE}, \
        SM %{MULTIPART_MISSING_SEMICOLON}, \
        IQ %{MULTIPART_INVALID_QUOTING}, \
        IP %{MULTIPART_INVALID_PART}, \
        IH %{MULTIPART_INVALID_HEADER_FOLDING}, \
        FL %{MULTIPART_FILE_LIMIT_EXCEEDED}'"
    SecRule MULTIPART_UNMATCHED_BOUNDARY "@eq 1" \
        "id:'200004',phase:2,t:none,log,deny,msg:'Multipart parser detected a possible unmatched boundary.'"
    SecPcreMatchLimit 1000
    SecPcreMatchLimitRecursion 1000
    SecRule TX:/^MSC_/ "!@streq 0" \
        "id:'200005',phase:2,t:none,deny,msg:'ModSecurity internal error flagged: %{MATCHED_VAR_NAME}'"
    SecResponseBodyAccess On
    SecResponseBodyMimeType text/plain text/html text/xml
    SecResponseBodyLimit 524288
    SecResponseBodyLimitAction ProcessPartial
    SecTmpDir /tmp/
    SecDataDir /tmp/
    SecDebugLog /var/log/nginx/modsec_debug.log
    SecDebugLogLevel 3
    SecAuditEngine RelevantOnly
    SecAuditLogRelevantStatus "^(?:5|4(?!04))"
    SecAuditLogParts ABIJDEFHZ
    SecAuditLogType Serial
    SecAuditLog /var/log/nginx/modsec_audit.log
    SecAuditLogFormat Json
    SecArgumentSeparator &
    SecCookieFormat 0
    SecUnicodeMapFile ${pkgs.spdev.libmodsecurity}/share/modsecurity/unicode.mapping 20127
    SecStatusEngine On
  '';

  environment.etc."modsecurity/crs-setup.conf".text = ''
    SecDefaultAction "phase:1,log,auditlog,pass"
    SecDefaultAction "phase:2,log,auditlog,pass"
    SecCollectionTimeout 600
    SecAction \
        "id:900990,\
        phase:1,\
        nolog,\
        pass,\
        t:none,\
        setvar:tx.crs_setup_version=332"
  '';

  services.nginx = {
    ...
    virtualHosts = {
      ...
      "_example_domain_" = {
        ...
        extraConfig = ''
          modsecurity on;
          modsecurity_rules_file /etc/modsecurity/modsecurity_includes.conf;
        '';
      };
    };
  };
```
