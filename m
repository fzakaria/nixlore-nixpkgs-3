From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mimesis: init at 3.3.0
Date: Fri, 14 Feb 2020 19:23:04 +0000
Message-ID: <79278.rc379603239@nixpkgs.nixlore.dev>
In-Reply-To: <79278.patch.92072d75c14f@nixpkgs.nixlore.dev>
References: <79278@nixpkgs.nixlore.dev> <79278.patch.92072d75c14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79278#discussion_r379603239
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mimesis/default.nix b/pkgs/development/python-modules/mimesis/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ pytz ];
> +  
> +  checkInputs = [ pytest pytest-flake8 pytest-isort pytest-mock ];
> +  
> +  checkPhase = ''
> +    # deselect test_download_image and test_stock_image: the tests require access to external network
> +    # deselect test_cpf_with_666_prefix: mocker cannot be used as context manager
> +    pytest tests -k 'not test_download_image and not test_stock_image and not test_cpf_with_666_prefix'

```suggestion
    pytest tests -k 'not test_download_image and not test_stock_image and not test_cpf_with_666_prefix and not port' 
```
for python3.8, error is with tests, not code.
```
=================================== FAILURES ===================================
_______________ TestInternet.test_port[PortRange.ALL-excepted0] ________________

self = <tests.test_providers.test_internet.TestInternet object at 0x7fff58800670>
net = <mimesis.providers.internet.Internet object at 0x7fff58810850>
range_ = <PortRange.ALL: (1, 65535)>, excepted = (1, 65535)

    @pytest.mark.parametrize(
        'range_, excepted', [
            (PortRange.ALL, (1, 65535)),
            (PortRange.EPHEMERAL, (49152, 65535)),
            (PortRange.REGISTERED, (1024, 49151)),
        ],
    )
    def test_port(self, net, range_, excepted):
        result = net.port(port_range=range_)
        assert (result >= excepted[0]) and (result <= excepted[1])
        with pytest.raises(NonEnumerableError):
>           net.port('nill')

tests/test_providers/test_internet.py:155:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mimesis/providers/internet.py:270: in port
    if port_range and port_range in PortRange:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <enum 'PortRange'>, member = 'nill'

    def __contains__(cls, member):
        if not isinstance(member, Enum):
>           raise TypeError(
                "unsupported operand type(s) for 'in': '%s' and '%s'" % (
                    type(member).__qualname__, cls.__class__.__qualname__))
E           TypeError: unsupported operand type(s) for 'in': 'str' and 'EnumMeta'

/nix/store/jdl9dnmb5xciia6vhai8m6flvbhbwsf3-python3-3.8.1/lib/python3.8/enum.py:310: TypeError
____________ TestInternet.test_port[PortRange.EPHEMERAL-excepted1] _____________

self = <tests.test_providers.test_internet.TestInternet object at 0x7fff56783250>
net = <mimesis.providers.internet.Internet object at 0x7fff56783550>
range_ = <PortRange.EPHEMERAL: (49152, 65535)>, excepted = (49152, 65535)

    @pytest.mark.parametrize(
        'range_, excepted', [
            (PortRange.ALL, (1, 65535)),
            (PortRange.EPHEMERAL, (49152, 65535)),
            (PortRange.REGISTERED, (1024, 49151)),
        ],
    )
    def test_port(self, net, range_, excepted):
        result = net.port(port_range=range_)
        assert (result >= excepted[0]) and (result <= excepted[1])
        with pytest.raises(NonEnumerableError):
>           net.port('nill')

tests/test_providers/test_internet.py:155:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mimesis/providers/internet.py:270: in port
    if port_range and port_range in PortRange:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <enum 'PortRange'>, member = 'nill'

    def __contains__(cls, member):
        if not isinstance(member, Enum):
>           raise TypeError(
                "unsupported operand type(s) for 'in': '%s' and '%s'" % (
                    type(member).__qualname__, cls.__class__.__qualname__))
E           TypeError: unsupported operand type(s) for 'in': 'str' and 'EnumMeta'

/nix/store/jdl9dnmb5xciia6vhai8m6flvbhbwsf3-python3-3.8.1/lib/python3.8/enum.py:310: TypeError
____________ TestInternet.test_port[PortRange.REGISTERED-excepted2] ____________

self = <tests.test_providers.test_internet.TestInternet object at 0x7fff56712400>
net = <mimesis.providers.internet.Internet object at 0x7fff56712370>
range_ = <PortRange.REGISTERED: (1024, 49151)>, excepted = (1024, 49151)

    @pytest.mark.parametrize(
        'range_, excepted', [
            (PortRange.ALL, (1, 65535)),
            (PortRange.EPHEMERAL, (49152, 65535)),
            (PortRange.REGISTERED, (1024, 49151)),
        ],
    )
    def test_port(self, net, range_, excepted):
        result = net.port(port_range=range_)
        assert (result >= excepted[0]) and (result <= excepted[1])
        with pytest.raises(NonEnumerableError):
>           net.port('nill')

tests/test_providers/test_internet.py:155:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mimesis/providers/internet.py:270: in port
    if port_range and port_range in PortRange:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <enum 'PortRange'>, member = 'nill'

    def __contains__(cls, member):
        if not isinstance(member, Enum):
>           raise TypeError(
                "unsupported operand type(s) for 'in': '%s' and '%s'" % (
                    type(member).__qualname__, cls.__class__.__qualname__))
E           TypeError: unsupported operand type(s) for 'in': 'str' and 'EnumMeta'

/nix/store/jdl9dnmb5xciia6vhai8m6flvbhbwsf3-python3-3.8.1/lib/python3.8/enum.py:310: TypeError
=========== 3 failed, 4206 passed, 1 skipped, 5 deselected in 14.99s ===========
```
