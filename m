From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 04:47:51 +0000
Message-ID: <85026.c615039287@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615039287
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am used this config
 ```
################################################################################################################################################################################################################
  # Config Nginx Unit                                                                                                                                                                                            #
  ################################################################################################################################################################################################################

  environment.etc."unit-php72.ini".text = ''
    ; Extensions
    extension = ${pkgs.nur.repos.izorkin.php72Packages-unit.apcu}/lib/php/extensions/apcu.so
    extension = ${pkgs.nur.repos.izorkin.php72Packages-unit.imagick}/lib/php/extensions/imagick.so
    extension = ${pkgs.nur.repos.izorkin.php72Packages-unit.memcached}/lib/php/extensions/memcached.so
    extension = ${pkgs.nur.repos.izorkin.php72Packages-unit.event}/lib/php/extensions/event.so
    extension = ${pkgs.nur.repos.izorkin.php72Packages-unit.protobuf}/lib/php/extensions/protobuf.so
    zend_extension = ${pkgs.nur.repos.izorkin.php72-unit}/lib/php/extensions/opcache.so
  '';

  environment.etc."unit-php73.ini".text = ''
    ; Extensions
    extension = ${pkgs.nur.repos.izorkin.php73Packages-unit.apcu}/lib/php/extensions/apcu.so
    extension = ${pkgs.nur.repos.izorkin.php73Packages-unit.imagick}/lib/php/extensions/imagick.so
    extension = ${pkgs.nur.repos.izorkin.php73Packages-unit.memcached}/lib/php/extensions/memcached.so
    extension = ${pkgs.nur.repos.izorkin.php73Packages-unit.event}/lib/php/extensions/event.so
    extension = ${pkgs.nur.repos.izorkin.php73Packages-unit.protobuf}/lib/php/extensions/protobuf.so
    zend_extension = ${pkgs.nur.repos.izorkin.php73-unit}/lib/php/extensions/opcache.so
  '';

  environment.etc."php.d/default.ini".text = ''
    ; Flags
    allow_url_fopen = off
    allow_url_include = 0ff
    cgi.fix_pathinfo = 0
    fastcgi.logging = on
    error_reporting = E_ALL
    display_errors = off
    display_startup_errors = off
    log_errors = on
    expose_php = Off
    report_memleaks = On
    short_open_tag = On
    zend.enable_gc = On
    ; Limits
    memory_limit = 320M
    post_max_size = 64M
    upload_max_filesize = 64M
    max_execution_time = 30
    max_input_time = 30
    rlimit_files = 131072
    rlimit_core = unlimited
    ; Opcache
    opcache.enable = 1
    opcache.memory_consumption = 128
    opcache.interned_strings_buffer = 8
    opcache.max_accelerated_files = 4000
    opcache.max_file_size = 1M
    opcache.revalidate_freq = 20
    opcache.save_comments = 0
    opcache.load_comments = 0
    opcache.fast_shutdown = 1
    opcache.enable_cli = 0
    opcache.use_cwd = 1
    ; Paths & files
    open_basedir = /dev/urandom:/proc/cpuinfo:/proc/meminfo:/etc/ssl/certs:${cfgPath}
    session.entropy_file = /dev/urandom
    openssl.cafile = /etc/ssl/certs/ca-bundle.crt
    openssl.capath = /etc/ssl/certs
    ; Session
    session.entropy_length = 1024
    session.cookie_httponly = on
    session.hash_function = sha512
    session.hash_bits_per_character = 6
    session.gc_probability = 1
    session.gc_divisor = 1000
    session.gc_maxlifetime = 1440
    ; Session handler
    session.save_handler = memcached
    session.save_path = "127.0.0.1:11211"
    ; Sendmail
    sendmail_path = "/run/wrappers/bin/sendmail -t -i"
    ; Others
    disable_functions = exec,passthru,shell_exec,system,pcntl_alarm,pcntl_async_signals,pcntl_exec,pcntl_fork,pcntl_get_last_error,pcntl_getpriority,pcntl_setpriority,pcntl_signal,pcntl_signal_dispatch,pcntl_signal_get_handler,pcntl_sigprocmask,pcntl_sigtimedwait,pcntl_sigwaitinfo,pcntl_strerror,pcntl_wait,pcntl_waitpid,pcntl_wexitstatus,pcntl_wifcontinued,pcntl_wifexited,pcntl_wifsignaled,pcntl_wifstopped,pcntl_wstopsig,pcntl_wtermsig
    emergency_restart_threshold 10
    emergency_restart_interval 1m
    process_control_timeout 10s
    zlib.output_compression = Off
    zlib.output_compression_level = -1
    date.timezone = "Europe/Moscow"
  '';

  systemd.services.unit.serviceConfig.ReadWritePaths = [ "/var/data/mail/pgp" "${cfgHWS02}" ];

  services.unit = {
    enable = true;
    package = pkgs.unit;
    config = ''
      {
        "listeners": {
          "*:8311": {
            "application": "php-72-info"
          },
          "*:8312": {
            "application": "php-72-bench"
          },
          "*:8313": {
            "application": "php-72-prober"
          },
          "*:8321": {
            "application": "php-72-roundcube"
          }
        },
        "applications": {
          "php-72-roundcube": {
            "type": "php 7.2",
            "processes": 4,
            "user": "web-php02",
            "group": "web-php02",
            "root": "${cfgHWS02}/www/public_html",
            "script": "index.php",
            "isolation": {
              "namespaces": {
                "cgroup": true,
                "credential": true,
                "mount": true,
                "pid": true,
                "uname": true
              },
              "uidmap": [
                {"container": 22032, "host": 22032, "size": 1}
              ],
              "gidmap": [
                {"container": 22032, "host": 22032, "size": 1},
                {"container": 32000, "host": 32000, "size": 1},
                {"container": 37101, "host": 37101, "size": 1}
              ]
            },
            "options": {
              "file": "/etc/unit-php72.ini",
              "admin": {
                "max_execution_time": "30",
                "max_input_time": "30",
                "display_errors": "off",
                "display_startup_errors": "off",
                "open_basedir": "/dev/urandom:/etc/ssl/certs:/run/current-system/sw/bin/gpg2:/run/current-system/sw/bin/gpg-agent:/run/current-system/sw/bin/gpgconf:/var/data/mail/pgp:${cfgHWS02}/tmp:${cfgHWS02}/www",
                "sys_temp_dir": "${cfgHWS02}/tmp/misc",
                "upload_tmp_dir": "${cfgHWS02}/tmp/upload",
                "soap.wsdl_cache_dir": "${cfgHWS02}/tmp/wsdl",
              }
            }
          },
          "php-72-info": {
            "type": "php 7.2",
            "processes": 1,
            "user": "web-php01",
            "group": "web-php01",
            "root": "${pkgs.nur.repos.izorkin.php-info}",
            "script": "info.php",
            "isolation": {
              "namespaces": {
                "cgroup": true,
                "credential": true,
                "mount": true,
                "network": true,
                "pid": true,
                "uname": true
              },
              "uidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ],
              "gidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ]
            },
            "options": {
              "file": "/etc/unit-php72.ini",
              "admin": {
                "open_basedir": "/dev/urandom:/etc/ssl/certs:${pkgs.nur.repos.izorkin.php-info}",
              }
            }
          },
          "php-72-bench": {
            "type": "php 7.2",
            "processes": 1,
            "user": "web-php01",
            "group": "web-php01",
            "root": "${pkgs.nur.repos.izorkin.php-bench}",
            "script": "bench.php",
            "isolation": {
              "namespaces": {
                "cgroup": true,
                "credential": true,
                "mount": true,
                "network": true,
                "pid": true,
                "uname": true
              },
              "uidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ],
              "gidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ]
            },
            "options": {
              "file": "/etc/unit-php72.ini",
              "admin": {
                "memory_limit": "256m",
                "max_execution_time": "120",
                "open_basedir": "/dev/urandom:/proc/cpuinfo:/proc/meminfo:/etc/ssl/certs:${pkgs.nur.repos.izorkin.php-bench}",
              }
            }
          },
          "php-72-prober": {
            "type": "php 7.2",
            "processes": 1,
            "user": "web-php01",
            "group": "web-php01",
            "root": "${pkgs.nur.repos.izorkin.php-prober}",
            "script": "prober.php",
            "isolation": {
              "namespaces": {
                "cgroup": true,
                "credential": true,
                "mount": true,
                "pid": true,
                "uname": true
              },
              "uidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ],
              "gidmap": [
                {"container": 22031, "host": 22031, "size": 1}
              ]
            },
            "options": {
              "file": "/etc/unit-php72.ini",
              "admin": {
                "memory_limit": "256m",
                "max_execution_time": "120",
                "open_basedir": "/etc/ssl/certs:/dev/urandom:/proc/cpuinfo:/proc/loadavg:/proc/meminfo:/proc/net/dev:/proc/stat:/proc/uptime:${pkgs.nur.repos.izorkin.php-prober}",
              }
            }
          }
        }
      }
    '';
  };
```

Modules loading from ini file `"options": { "file": "/etc/unit-php72.ini",`
